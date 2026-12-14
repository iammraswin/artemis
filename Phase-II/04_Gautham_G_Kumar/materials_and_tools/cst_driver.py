"""CST Studio Suite 2021 automation driver for Project Artemis Phase 2.

Must be executed with CST's bundled Python 3.6 interpreter:
    "C:\\Program Files (x86)\\CST Studio Suite 2021\\AMD64\\python\\python.exe" scripts/cst_driver.py ...
"""

import argparse
import csv
import math
import os
import shutil
import sys
from pathlib import Path

CST_PYTHON_LIB = r"C:\Program Files (x86)\CST Studio Suite 2021\AMD64\python_cst_libraries"
if CST_PYTHON_LIB not in sys.path:
    sys.path.insert(0, CST_PYTHON_LIB)

import cst.interface  # noqa: E402
import cst.results    # noqa: E402


def list_result_trees(cst_path: Path) -> list:
    """List available 1D/3D result tree paths in a CST project."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    return m3d.get_tree_items()


def export_1d_s11_csv(
    cst_path: Path,
    out_csv: Path,
    tree_item: str = r"1D Results\S-Parameters\S1,1",
    run_id: int = 0,
) -> dict:
    """Export a 1D complex S-parameter curve to CSV (freq_GHz, S11_dB, Re, Im) and return min S11."""
    project = cst.results.ProjectFile(str(cst_path), allow_interactive=True)
    m3d = project.get_3d()
    if run_id == 0:
        avail = m3d.get_run_ids(tree_item)
        if avail and 0 not in avail:
            run_id = avail[-1]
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
            mag = abs(val)
            db = 20.0 * math.log10(mag) if mag > 1e-12 else -240.0
            if db < min_db:
                min_db = db
                min_freq = freq
            writer.writerow([freq, round(db, 4), val.real, val.imag])

    return {"min_freq_GHz": min_freq, "min_S11_dB": min_db, "points": len(xdata)}


def clone_cst_project(src_cst: Path, dst_cst: Path, model_only: bool = True) -> None:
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


def run_vba_history(cst_path: Path, history_name: str, vba_code: str, solve: bool = False) -> None:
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


def main() -> None:
    parser = argparse.ArgumentParser(description="CST Studio Suite 2021 automation driver.")
    sub = parser.add_subparsers(dest="cmd")
    sub.required = True

    p_inspect = sub.add_parser("inspect", help="List result tree items in a .cst file")
    p_inspect.add_argument("cst_file", type=Path)

    p_export = sub.add_parser("export-s11", help="Export S1,1 from a .cst file to CSV")
    p_export.add_argument("cst_file", type=Path)
    p_export.add_argument("out_csv", type=Path)
    p_export.add_argument("--tree-item", default=r"1D Results\S-Parameters\S1,1")
    p_export.add_argument("--run-id", type=int, default=0)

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
    elif args.cmd == "export-s11":
        summary = export_1d_s11_csv(args.cst_file, args.out_csv, args.tree_item, run_id=args.run_id)
        print("Exported S1,1 -> {} | min S11 = {:.2f} dB @ {:.2f} GHz ({} pts)".format(
            args.out_csv, summary["min_S11_dB"], summary["min_freq_GHz"], summary["points"]
        ))
    elif args.cmd == "clone":
        clone_cst_project(args.src_cst, args.dst_cst, model_only=not args.full)
        print("Cloned {} -> {}".format(args.src_cst, args.dst_cst))


if __name__ == "__main__":
    main()
