"""CST Studio Suite 2021 automation driver for Project Artemis Phase 2.

Must be executed with CST's bundled Python 3.6 interpreter:
    "C:\\Program Files (x86)\\CST Studio Suite 2021\\AMD64\\python\\python.exe" scripts/cst_driver.py ...

Notes:
- Keep syntax Python 3.6 compatible (no PEP 563 annotations, no walrus operator).
- Never modify prototypes/basepaper.cst; use read-only inspection/export commands on it.
"""

import argparse
import csv
import math
import shutil
import sys
from pathlib import Path

CST_PYTHON_LIB = r"C:\Program Files (x86)\CST Studio Suite 2021\AMD64\python_cst_libraries"
if CST_PYTHON_LIB not in sys.path:
    sys.path.insert(0, CST_PYTHON_LIB)

import cst.interface  # noqa: E402
import cst.results    # noqa: E402


DEFAULT_S11_TREE = r"1D Results\S-Parameters\S1,1"
DEFAULT_RAD_EFF_TREE = r"1D Results\Efficiencies\Rad. Efficiency [1]"
DEFAULT_TOT_EFF_TREE = r"1D Results\Efficiencies\Tot. Efficiency [1]"


def _to_db_mag(val):
    mag = abs(val)
    return 20.0 * math.log10(mag) if mag > 1e-12 else -240.0


def _resolve_run_id(m3d, tree_item, run_id=0):
    avail = m3d.get_run_ids(tree_item)
    if not avail:
        return run_id
    if run_id in avail:
        return run_id
    return avail[-1]


def list_result_trees(cst_path):
    """List available 1D/3D result tree paths in a CST project."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    return m3d.get_tree_items()


def list_runs(cst_path, tree_item=DEFAULT_S11_TREE):
    """Return metadata for every run_id available for a given result tree item."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    run_ids = m3d.get_run_ids(tree_item)
    rows = []
    for rid in run_ids:
        res = m3d.get_result_item(tree_item, run_id=rid)
        xdata = res.get_xdata()
        ydata = res.get_ydata()
        min_db = 999.0
        min_freq = None
        for freq, val in zip(xdata, ydata):
            db = _to_db_mag(val)
            if db < min_db:
                min_db = db
                min_freq = freq
        params = m3d.get_parameter_combination(rid) or {}
        rows.append({
            "run_id": rid,
            "points": len(xdata),
            "min_freq_GHz": min_freq,
            "min_S11_dB": min_db,
            "params": params,
        })
    return rows


def _nearest_value(xdata, ydata, target_x):
    if not xdata or not ydata:
        return None
    best_i = 0
    best_d = abs(xdata[0] - target_x)
    for i in range(1, len(xdata)):
        d = abs(xdata[i] - target_x)
        if d < best_d:
            best_d = d
            best_i = i
    return ydata[best_i]


def _bandwidth_below_db(xdata, db_vals, threshold_db=-10.0, center_freq=None):
    """Compute contiguous -10 dB bandwidth around center_freq (or global min)."""
    if not xdata or not db_vals:
        return 0.0, None, None
    if center_freq is None:
        idx = min(range(len(db_vals)), key=lambda i: db_vals[i])
    else:
        idx = min(range(len(xdata)), key=lambda i: abs(xdata[i] - center_freq))
    if db_vals[idx] >= threshold_db:
        return 0.0, None, None
    lo = idx
    while lo > 0 and db_vals[lo - 1] <= threshold_db:
        lo -= 1
    hi = idx
    while hi < len(db_vals) - 1 and db_vals[hi + 1] <= threshold_db:
        hi += 1
    return xdata[hi] - xdata[lo], xdata[lo], xdata[hi]


def _discover_1d_metric_items(m3d):
    """Find available 1D efficiency, gain, directivity, and axial ratio items."""
    items = m3d.get_tree_items()
    found = {
        "rad_eff": [],
        "tot_eff": [],
        "realized_gain": [],
        "gain": [],
        "directivity": [],
        "axial_ratio": [],
    }
    for it in items:
        low = it.lower()
        if "rad. efficiency" in low:
            found["rad_eff"].append(it)
        elif "tot. efficiency" in low:
            found["tot_eff"].append(it)
        elif "axial ratio" in low:
            found["axial_ratio"].append(it)
        elif "realized gain" in low and it.startswith(("1D Results\\", "Tables\\")):
            found["realized_gain"].append(it)
        elif "directivity" in low and it.startswith(("1D Results\\", "Tables\\")):
            found["directivity"].append(it)
        elif "gain" in low and it.startswith(("1D Results\\", "Tables\\")):
            found["gain"].append(it)
    return found


def export_1d_s11_csv(cst_path, out_csv, tree_item=DEFAULT_S11_TREE, run_id=0):
    """Export a 1D complex S-parameter curve to CSV (freq_GHz, S11_dB, Re, Im) and return min S11."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    run_id = _resolve_run_id(m3d, tree_item, run_id=run_id)
    res = m3d.get_result_item(tree_item, run_id=run_id)
    xdata = res.get_xdata()
    ydata = res.get_ydata()

    out_csv.parent.mkdir(parents=True, exist_ok=True)
    min_db = 999.0
    min_freq = None

    with open(str(out_csv), "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["freq_GHz", "S11_dB", "S11_real", "S11_imag"])
        for freq, val in zip(xdata, ydata):
            db = _to_db_mag(val)
            if db < min_db:
                min_db = db
                min_freq = freq
            writer.writerow([freq, round(db, 4), val.real, val.imag])

    return {"run_id": run_id, "min_freq_GHz": min_freq, "min_S11_dB": min_db, "points": len(xdata)}


def export_1d_series_csv(cst_path, out_csv, tree_item, run_id=0, value_mode="auto"):
    """Export any 1D CST result item (efficiency, gain, directivity, axial ratio, VSWR) to CSV."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    run_id = _resolve_run_id(m3d, tree_item, run_id=run_id)
    res = m3d.get_result_item(tree_item, run_id=run_id)
    xdata = res.get_xdata()
    ydata = res.get_ydata()

    out_csv.parent.mkdir(parents=True, exist_ok=True)
    with open(str(out_csv), "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["freq_GHz", "value", "value_real", "value_imag", "value_dB"])
        for freq, val in zip(xdata, ydata):
            if isinstance(val, complex):
                v_re = val.real
                v_im = val.imag
                v_mag = abs(val)
            else:
                v_re = float(val)
                v_im = 0.0
                v_mag = abs(v_re)
            if value_mode == "pct":
                v_out = v_mag * 100.0
                v_db = 10.0 * math.log10(v_mag) if v_mag > 1e-12 else -120.0
            elif value_mode == "db":
                v_out = 20.0 * math.log10(v_mag) if v_mag > 1e-12 else -240.0
                v_db = v_out
            else:
                v_out = v_re if abs(v_im) < 1e-12 else v_mag
                v_db = 20.0 * math.log10(v_mag) if v_mag > 1e-12 else -240.0
            writer.writerow([freq, round(v_out, 6), v_re, v_im, round(v_db, 4)])

    return {"run_id": run_id, "tree_item": tree_item, "points": len(xdata)}


def export_baseline_bundle(cst_path, out_dir, run_ids=None, s11_name="baseline_s11.csv", metrics_name="baseline_metrics.csv"):
    """Export multi-run S11 curves and full summary metrics CSV from a CST project (read-only)."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    discovered = _discover_1d_metric_items(m3d)

    avail_runs = m3d.get_run_ids(DEFAULT_S11_TREE)
    if not run_ids:
        target_runs = list(avail_runs)
    else:
        target_runs = [rid for rid in run_ids if rid in avail_runs]

    out_dir.mkdir(parents=True, exist_ok=True)
    s11_path = out_dir / s11_name
    metrics_path = out_dir / metrics_name

    metric_rows = []
    with open(str(s11_path), "w", newline="", encoding="utf-8") as fs11:
        s11_writer = csv.writer(fs11)
        s11_writer.writerow(["run_id", "Sm_S_m", "freq_GHz", "S11_dB", "S11_real", "S11_imag"])

        for rid in target_runs:
            params = m3d.get_parameter_combination(rid) or {}
            sm_val = params.get("Sm", "")
            res = m3d.get_result_item(DEFAULT_S11_TREE, run_id=rid)
            xdata = res.get_xdata()
            ydata = res.get_ydata()
            db_vals = []
            min_db = 999.0
            min_freq = None
            for freq, val in zip(xdata, ydata):
                db = _to_db_mag(val)
                db_vals.append(db)
                if db < min_db:
                    min_db = db
                    min_freq = freq
                s11_writer.writerow([rid, sm_val, freq, round(db, 4), val.real, val.imag])

            bw_ghz, f_lo, f_hi = _bandwidth_below_db(xdata, db_vals, threshold_db=-10.0, center_freq=min_freq)

            rad_eff_fres = ""
            rad_eff_max = ""
            if discovered["rad_eff"]:
                rad_item = discovered["rad_eff"][0]
                if rid in m3d.get_run_ids(rad_item):
                    rres = m3d.get_result_item(rad_item, run_id=rid)
                    rxd, ryd = rres.get_xdata(), rres.get_ydata()
                    rv = _nearest_value(rxd, ryd, min_freq)
                    if rv is not None:
                        rad_eff_fres = round(abs(rv) * 100.0, 2)
                    if ryd:
                        rad_eff_max = round(max(abs(y) * 100.0 for y in ryd), 2)

            tot_eff_fres = ""
            tot_eff_max = ""
            if discovered["tot_eff"]:
                tot_item = discovered["tot_eff"][0]
                if rid in m3d.get_run_ids(tot_item):
                    tres = m3d.get_result_item(tot_item, run_id=rid)
                    txd, tyd = tres.get_xdata(), tres.get_ydata()
                    tv = _nearest_value(txd, tyd, min_freq)
                    if tv is not None:
                        tot_eff_fres = round(abs(tv) * 100.0, 2)
                    if tyd:
                        tot_eff_max = round(max(abs(y) * 100.0 for y in tyd), 2)

            rgain_val = ""
            if discovered["realized_gain"]:
                gitem = discovered["realized_gain"][0]
                if rid in m3d.get_run_ids(gitem):
                    gres = m3d.get_result_item(gitem, run_id=rid)
                    gyd = gres.get_ydata()
                    if gyd:
                        rgain_val = round(max(abs(y) for y in gyd), 3)

            dir_val = ""
            if discovered["directivity"]:
                ditem = discovered["directivity"][0]
                if rid in m3d.get_run_ids(ditem):
                    dres = m3d.get_result_item(ditem, run_id=rid)
                    dyd = dres.get_ydata()
                    if dyd:
                        dir_val = round(max(abs(y) for y in dyd), 3)

            ar_min_val = ""
            if discovered["axial_ratio"]:
                aitem = discovered["axial_ratio"][0]
                if rid in m3d.get_run_ids(aitem):
                    ares = m3d.get_result_item(aitem, run_id=rid)
                    ayd = ares.get_ydata()
                    if ayd:
                        ar_min_val = round(min(abs(y) for y in ayd), 3)

            metric_rows.append({
                "run_id": rid,
                "Sm_S_m": sm_val,
                "sigma_graphene": params.get("sigma_graphene", ""),
                "W_patch_mm": params.get("W_patch", ""),
                "L_patch_mm": params.get("L_patch", ""),
                "W_feed_mm": params.get("W_feed", ""),
                "L_gnd_mm": params.get("L_gnd", ""),
                "min_freq_GHz": round(min_freq, 4) if min_freq is not None else "",
                "min_S11_dB": round(min_db, 4),
                "BW_10dB_GHz": round(bw_ghz, 4),
                "f_lo_10dB_GHz": round(f_lo, 4) if f_lo is not None else "",
                "f_hi_10dB_GHz": round(f_hi, 4) if f_hi is not None else "",
                "rad_eff_at_fres_pct": rad_eff_fres,
                "rad_eff_max_pct": rad_eff_max,
                "tot_eff_at_fres_pct": tot_eff_fres,
                "tot_eff_max_pct": tot_eff_max,
                "peak_realized_gain_dBi": rgain_val,
                "peak_directivity_dBi": dir_val,
                "min_axial_ratio_dB": ar_min_val,
            })

    if metric_rows:
        with open(str(metrics_path), "w", newline="", encoding="utf-8") as fm:
            writer = csv.DictWriter(fm, fieldnames=list(metric_rows[0].keys()))
            writer.writeheader()
            writer.writerows(metric_rows)

    return {
        "s11_csv": str(s11_path),
        "metrics_csv": str(metrics_path),
        "runs_exported": len(target_runs),
        "discovered_metrics": discovered,
    }


def clone_cst_project(src_cst, dst_cst, model_only=True):
    """Safely clone a .cst project file and its Model/ (or full companion) folder."""
    dst_cst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(str(src_cst), str(dst_cst))
    src_dir = src_cst.with_suffix("")
    dst_dir = dst_cst.with_suffix("")
    if src_dir.is_dir():
        if dst_dir.exists():
            shutil.rmtree(str(dst_dir))
        if model_only and (src_dir / "Model").is_dir():
            dst_dir.mkdir(parents=True, exist_ok=True)
            shutil.copytree(str(src_dir / "Model"), str(dst_dir / "Model"))
        else:
            shutil.copytree(str(src_dir), str(dst_dir))


def run_vba_history(cst_path, history_name, vba_code, solve=False):
    """Open a CST project headlessly, append a VBA history item, save, and optionally solve."""
    de = cst.interface.DesignEnvironment()
    try:
        proj = de.open_project(str(cst_path))
        m3d = proj.modeler
        m3d.add_to_history(history_name, vba_code)
        if solve:
            m3d.run_solver()
        proj.save()
        proj.close()
    finally:
        de.close()


def main():
    parser = argparse.ArgumentParser(description="CST Studio Suite 2021 automation driver.")
    sub = parser.add_subparsers(dest="cmd")
    sub.required = True

    p_inspect = sub.add_parser("inspect", help="List result tree items in a .cst file")
    p_inspect.add_argument("cst_file", type=Path)

    p_runs = sub.add_parser("list-runs", help="List all run_ids, min S11, and parameter combinations")
    p_runs.add_argument("cst_file", type=Path)
    p_runs.add_argument("--tree-item", default=DEFAULT_S11_TREE)

    p_export = sub.add_parser("export-s11", help="Export S1,1 from a .cst file to CSV")
    p_export.add_argument("cst_file", type=Path)
    p_export.add_argument("out_csv", type=Path)
    p_export.add_argument("--tree-item", default=DEFAULT_S11_TREE)
    p_export.add_argument("--run-id", type=int, default=0)

    p_series = sub.add_parser("export-series", help="Export any 1D result item (efficiency, gain, AR, VSWR) to CSV")
    p_series.add_argument("cst_file", type=Path)
    p_series.add_argument("tree_item")
    p_series.add_argument("out_csv", type=Path)
    p_series.add_argument("--run-id", type=int, default=0)
    p_series.add_argument("--mode", choices=["auto", "pct", "db"], default="auto")

    p_bundle = sub.add_parser("export-bundle", help="Export baseline_s11.csv and baseline_metrics.csv for one or more runs")
    p_bundle.add_argument("cst_file", type=Path)
    p_bundle.add_argument("out_dir", type=Path)
    p_bundle.add_argument("--run-ids", type=int, nargs="*", default=None)
    p_bundle.add_argument("--s11-name", default="baseline_s11.csv")
    p_bundle.add_argument("--metrics-name", default="baseline_metrics.csv")

    p_clone = sub.add_parser("clone", help="Clone a .cst project and its Model/ folder")
    p_clone.add_argument("src_cst", type=Path)
    p_clone.add_argument("dst_cst", type=Path)
    p_clone.add_argument("--full", action="store_true", help="Copy full result cache as well")

    args = parser.parse_args()

    if args.cmd == "inspect":
        items = list_result_trees(args.cst_file)
        print("Result items ({}):".format(len(items)))
        for item in items[:40]:
            print(" ", item)
        if len(items) > 40:
            print("  ... ({} more)".format(len(items) - 40))
    elif args.cmd == "list-runs":
        rows = list_runs(args.cst_file, tree_item=args.tree_item)
        print("Runs found ({}):".format(len(rows)))
        for r in rows:
            p = r["params"]
            print("  run_id={} | min S11={:.2f} dB @ {:.2f} GHz ({} pts) | Sm={} W_p={} L_p={} L_gnd={} W_feed={}".format(
                r["run_id"], r["min_S11_dB"], r["min_freq_GHz"], r["points"],
                p.get("Sm"), p.get("W_patch"), p.get("L_patch"), p.get("L_gnd"), p.get("W_feed")
            ))
    elif args.cmd == "export-s11":
        summary = export_1d_s11_csv(args.cst_file, args.out_csv, args.tree_item, run_id=args.run_id)
        print("Exported S1,1 (run_id={}) -> {} | min S11 = {:.2f} dB @ {:.2f} GHz ({} pts)".format(
            summary["run_id"], args.out_csv, summary["min_S11_dB"], summary["min_freq_GHz"], summary["points"]
        ))
    elif args.cmd == "export-series":
        summary = export_1d_series_csv(args.cst_file, args.out_csv, args.tree_item, run_id=args.run_id, value_mode=args.mode)
        print("Exported {} (run_id={}) -> {} ({} pts)".format(
            summary["tree_item"], summary["run_id"], args.out_csv, summary["points"]
        ))
    elif args.cmd == "export-bundle":
        summary = export_baseline_bundle(
            args.cst_file,
            args.out_dir,
            run_ids=args.run_ids,
            s11_name=args.s11_name,
            metrics_name=args.metrics_name,
        )
        print("Exported {} runs -> {} & {}".format(
            summary["runs_exported"], summary["s11_csv"], summary["metrics_csv"]
        ))
        missing = [k for k, v in summary["discovered_metrics"].items() if not v]
        if missing:
            print("Note: no 1D tree items found for: {}".format(", ".join(missing)))
    elif args.cmd == "clone":
        clone_cst_project(args.src_cst, args.dst_cst, model_only=not args.full)
        print("Cloned {} -> {}".format(args.src_cst, args.dst_cst))


if __name__ == "__main__":
    main()
