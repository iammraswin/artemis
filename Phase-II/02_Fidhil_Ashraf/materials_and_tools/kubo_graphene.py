"""Kubo graphene surface conductivity and HfO2 gate-bias calculator for Project Artemis Phase 2.

Uses the e^{+j*omega*t} phasor convention (matching CST Studio Suite), where inductive
surface impedance Z_s = 1 / sigma_2d = R_s + j * X_s has X_s > 0.
"""

from __future__ import annotations

import argparse
import csv
import math
from pathlib import Path
from typing import Iterable

# Physical constants (SI)
E_CHARGE = 1.602176634e-19  # C
HBAR = 1.054571817e-34      # J*s
K_B = 1.380649e-23          # J/K
EPS_0 = 8.8541878128e-12    # F/m
V_FERMI = 1.0e6             # m/s (graphene Fermi velocity)


def kubo_intraband(freq_hz: float, mu_c_ev: float, tau_s: float = 1.0e-12, temp_k: float = 300.0) -> complex:
    """Compute 2D intraband graphene surface conductivity (S) via Kubo formalism."""
    omega = 2.0 * math.pi * freq_hz
    mu_j = mu_c_ev * E_CHARGE
    k_bt = K_B * temp_k

    prefactor = (E_CHARGE ** 2 * k_bt * tau_s) / (math.pi * (HBAR ** 2) * (1.0 + 1j * omega * tau_s))
    # Numerically stable evaluation of mu/(kBT) + 2*ln(exp(-mu/(kBT)) + 1)
    x = mu_j / k_bt
    log_term = math.log1p(math.exp(-x)) if x >= 0 else -x + math.log1p(math.exp(x))
    return prefactor * (x + 2.0 * log_term)


def kubo_interband(freq_hz: float, mu_c_ev: float, tau_s: float = 1.0e-12, temp_k: float = 300.0) -> complex:
    """Compute approximate 2D interband graphene surface conductivity (S) for hbar*omega << 2*mu_c or general THz."""
    omega = 2.0 * math.pi * freq_hz
    mu_j = abs(mu_c_ev) * E_CHARGE
    k_bt = K_B * temp_k
    gamma = 1.0 / (2.0 * tau_s)
    hbar_omega = HBAR * (omega - 1j * 2.0 * gamma)

    # Smooth approximation valid across sub-THz / THz (Hanson 2008)
    ratio = (hbar_omega - 2.0 * mu_j) / (hbar_omega + 2.0 * mu_j)
    term1 = 0.5 + (1.0 / math.pi) * (
        math.atan((HBAR * omega - 2.0 * mu_j) / (2.0 * k_bt))
    )
    term2 = (-1j / (2.0 * math.pi)) * complex(
        math.log(abs(ratio)),
        math.atan2(ratio.imag, ratio.real),
    )
    return (E_CHARGE ** 2 / (4.0 * HBAR)) * (term1 + term2)


def graphene_conductivity(
    freq_hz: float,
    mu_c_ev: float,
    tau_s: float = 1.0e-12,
    temp_k: float = 300.0,
    include_interband: bool = True,
) -> complex:
    """Return total 2D surface conductivity sigma_2d (S) at frequency freq_hz."""
    sigma = kubo_intraband(freq_hz, mu_c_ev, tau_s=tau_s, temp_k=temp_k)
    if include_interband:
        sigma += kubo_interband(freq_hz, mu_c_ev, tau_s=tau_s, temp_k=temp_k)
    return sigma


def gate_voltage_for_mu_c(
    mu_c_ev: float,
    t_ox_m: float = 20.0e-9,
    eps_ox: float = 25.0,
) -> float:
    """Compute electrostatic gate voltage Vg (V) for target chemical potential mu_c (eV).

    Models a parallel-plate gate capacitor (ALD HfO2: t_ox=20 nm, eps_r=25)
    in series with graphene's quantum capacitance (Dirac cone DOS).
    """
    mu_j = abs(mu_c_ev) * E_CHARGE
    n_s = (1.0 / math.pi) * (mu_j / (HBAR * V_FERMI)) ** 2
    v_ox = (E_CHARGE * n_s * t_ox_m) / (EPS_0 * eps_ox)
    v_total = v_ox + abs(mu_c_ev)
    return v_total if mu_c_ev >= 0 else -v_total


def generate_summary_table(
    freq_ghz: float = 260.0,
    mu_values: Iterable[float] = (0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.8, 1.0),
    tau_ps: float = 1.0,
    temp_k: float = 300.0,
    t_eff_um: float = 3.4,
) -> list[dict[str, float]]:
    """Compute conductivity, surface impedance, effective 3D sigma, and HfO2 gate voltage."""
    rows: list[dict[str, float]] = []
    freq_hz = freq_ghz * 1.0e9
    tau_s = tau_ps * 1.0e-12
    t_eff_m = t_eff_um * 1.0e-6

    for mu in mu_values:
        sigma_2d = graphene_conductivity(freq_hz, mu, tau_s=tau_s, temp_k=temp_k)
        z_s = 1.0 / sigma_2d
        sigma_3d_real = sigma_2d.real / t_eff_m
        v_g = gate_voltage_for_mu_c(mu)
        rows.append(
            {
                "mu_c_eV": mu,
                "Vg_V": v_g,
                "sigma_real_mS": sigma_2d.real * 1e3,
                "sigma_imag_mS": sigma_2d.imag * 1e3,
                "Rs_ohm_sq": z_s.real,
                "Xs_ohm_sq": z_s.imag,
                "sigma_3d_eff_S_m": sigma_3d_real,
            }
        )
    return rows


def export_cst_impedance_tables(
    out_dir: Path,
    mu_values: Iterable[float] = (0.0, 0.2, 0.4, 0.5, 0.8, 1.0),
    f_min_ghz: float = 220.0,
    f_max_ghz: float = 290.0,
    num_points: int = 141,
    tau_ps: float = 1.0,
    temp_k: float = 300.0,
) -> list[Path]:
    """Export 3-column CST Tabulated Surface Impedance files (freq_GHz, Rs, Xs)."""
    out_dir.mkdir(parents=True, exist_ok=True)
    tau_s = tau_ps * 1.0e-12
    step = (f_max_ghz - f_min_ghz) / max(num_points - 1, 1)
    exported: list[Path] = []

    for mu in mu_values:
        fname = out_dir / f"Graphene_Zs_{mu:.1f}eV_220_290GHz.txt"
        lines: list[str] = []
        for idx in range(num_points):
            f_ghz = f_min_ghz + idx * step
            z_s = 1.0 / graphene_conductivity(f_ghz * 1.0e9, mu, tau_s=tau_s, temp_k=temp_k)
            lines.append(f"{f_ghz:.4f}\t{z_s.real:.6f}\t{z_s.imag:.6f}")
        fname.write_text("\n".join(lines) + "\n", encoding="utf-8")
        exported.append(fname)
    return exported


def main() -> None:
    parser = argparse.ArgumentParser(description="Kubo graphene conductivity & HfO2 bias calculator.")
    parser.add_argument("--freq-ghz", type=float, default=260.0, help="Evaluation frequency in GHz (default: 260)")
    parser.add_argument("--tau-ps", type=float, default=1.0, help="Relaxation time tau in ps (default: 1.0)")
    parser.add_argument("--temp-k", type=float, default=300.0, help="Temperature in K (default: 300)")
    parser.add_argument("--t-eff-um", type=float, default=3.4, help="Effective thickness in um for 3D bulk sigma (default: 3.4)")
    parser.add_argument("--csv-out", type=Path, default=None, help="Optional CSV output path")
    parser.add_argument("--cst-txt-dir", type=Path, default=None, help="Optional dir to export 220-290 GHz CST Surface Impedance .txt tables")
    args = parser.parse_args()

    rows = generate_summary_table(
        freq_ghz=args.freq_ghz,
        tau_ps=args.tau_ps,
        temp_k=args.temp_k,
        t_eff_um=args.t_eff_um,
    )

    print(f"Graphene Kubo Summary @ f = {args.freq_ghz:.1f} GHz, tau = {args.tau_ps:.2f} ps, T = {args.temp_k:.0f} K")
    print(f"{'mu_c (eV)':>9} | {'Vg (V)':>7} | {'Re(sig) mS':>10} | {'Im(sig) mS':>10} | {'Rs (Ohm)':>9} | {'Xs (Ohm)':>9} | {'sig_3D (S/m)':>13}")
    print("-" * 82)
    for r in rows:
        print(
            f"{r['mu_c_eV']:9.2f} | {r['Vg_V']:7.3f} | {r['sigma_real_mS']:10.4f} | "
            f"{r['sigma_imag_mS']:10.4f} | {r['Rs_ohm_sq']:9.2f} | {r['Xs_ohm_sq']:9.2f} | "
            f"{r['sigma_3d_eff_S_m']:13.2e}"
        )

    if args.csv_out:
        args.csv_out.parent.mkdir(parents=True, exist_ok=True)
        with args.csv_out.open("w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
            writer.writeheader()
            writer.writerows(rows)
        print(f"\nSaved CSV to {args.csv_out}")

    if args.cst_txt_dir:
        paths = export_cst_impedance_tables(
            args.cst_txt_dir,
            tau_ps=args.tau_ps,
            temp_k=args.temp_k,
        )
        print(f"Exported {len(paths)} CST 220-290 GHz impedance tables to {args.cst_txt_dir}")


if __name__ == "__main__":
    main()
