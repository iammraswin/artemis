"""Create self-contained per-member Phase 2 folders for Project Artemis.

Each member gets:
  Phase-II/<member_folder>/
    ├── <member>_Work_Assignment.docx
    ├── README.md
    ├── models/                 (minimal ~4.9 MB CST baseline clone(s) ready to edit)
    ├── materials_and_tools/    (Kubo scripts, 220-290 GHz CST impedance tables, baseline params, Phase 1 report)
    ├── papers/                 (Base Paper + track-specific reference PDFs)
    └── results/                (upload folder with UPLOAD_RESULTS_HERE.md checklist)
"""

from __future__ import annotations

import shutil
import sys
from pathlib import Path

ROOT = Path(r"c:\Users\Aswin\Local Drive\artemis")
PHASE2_DIR = ROOT / "Phase-II"
BASE_CST = ROOT / "prototypes" / "basepaper.cst"
BASE_DIR = ROOT / "prototypes" / "basepaper"
PAPERS_DIR = ROOT / "Phase-1" / "Research Papers"

sys.path.insert(0, str(ROOT / "scripts"))
import generate_phase2_assignment_docs as docgen  # noqa: E402
import kubo_graphene  # noqa: E402


BASE_PAPER_PDF = "Graphene-Based_Reconfigurable_On-Chip_Antenna_for_6G_Satellite_IoT.pdf"

MEMBER_RESOURCES = {
    "01_Aswin_VA": {
        "starter_cst": ["00_baseline_check.cst", "05_artemis_phase2_final.cst"],
        "papers": [
            BASE_PAPER_PDF,
            "A_Study_on_THz_Communications_between_LEO_Constellations_and_Earth_Stations.pdf",
            "Flexible_Antennas_for_6G_Communication_and_Harsh_Environments_Design_Materials_Fabrication_Testing_and_AI_ML_Integration.pdf",
            "High-Gain_Circularly_Polarized_Active_Integrated_Antenna_Array_for_LEO_Inter-Satellite_Link_Applications - Copy.pdf",
            "Reconfigurable_and_Multiband_Graphene_THz_Antenna_Design_Optimized_Using_Machine_Learning - Copy.pdf",
            "A_Review_on_Antenna_Technology_Developments_for_Sub-THz_Wireless_Communication_Application_Challenges_and_Opportunities.pdf",
            "Next-Generation_Reconfigurable_Antenna_Systems_for_6G_Challenges_Architectures_and_Vision_copy.pdf",
        ],
    },
    "02_Fidhil_Ashraf": {
        "starter_cst": ["02_dgs_amc_antenna.cst"],
        "papers": [
            BASE_PAPER_PDF,
            "A_Review_on_Antenna_Technology_Developments_for_Sub-THz_Wireless_Communication_Application_Challenges_and_Opportunities.pdf",
            "High-Gain_and_High-Efficiency_Sub-Terahertz_Antenna-on-Chip_With_Microbumps_for_Highly-Integrated_Systems.pdf",
            "An_Ultrawideband_Reconfigurable_Folded_Reflectarray_Antenna_Based_on_Multimode_Metasurface.pdf",
            "A_Broadband_and_Low-Profile_Circularly_Polarized_Folded_Transmitarray_for_Satellite-Assisted_Internet_of_Things_Communications - Copy.pdf",
            "140-GHz_Affordable_Miniaturized_Array_Antenna-on-Package_for_Sub-THz_Transceiver.pdf",
        ],
    },
    "03_Fathima_Fitha": {
        "starter_cst": ["03_cp_asymmetric_gate.cst"],
        "papers": [
            BASE_PAPER_PDF,
            "Next-Generation_mm-Wave_Communication_Enabled_by_Smart_Antenna_with_Reconfigurable_Polarization - Copy.pdf",
            "Plasmonic Antennas Based on Rectangular Graphene Nanoribbons.pdf",
            "A_Coaxially_Located_K_Ka-Band_Shared_Aperture_Dual_Circularly_Polarized_Phased_Array_Antenna - Copy.pdf",
            "High-Gain_Circularly_Polarized_Active_Integrated_Antenna_Array_for_LEO_Inter-Satellite_Link_Applications - Copy.pdf",
            "Two-Dimensional_Scanning_Array_in_Quad-Polarization_Based_on_Pattern_and_Polarization_Reconfigurable_Element_With_Single_Feed - Copy.pdf",
        ],
    },
    "04_Gautham_G_Kumar": {
        "starter_cst": ["04_beam_steering.cst"],
        "papers": [
            BASE_PAPER_PDF,
            "A_pattern_reconfigurable_hybrid_graphene-metal_ter.pdf",
            "A_Millimeter-Wave_Compact_Pattern_Reconfigurable_Antenna_Array_With_Improved_Spatial_Coverage.pdf",
            "High-Order-Mode_Antenna_With_Pattern_Reconfigurability_for_Intelligent_IoT_Applications.pdf",
            "Merging_the_Graphene_Surface_Plasmon_and_Fringing_Field_Resonance_for_Multifunctional_THz_Antenna.pdf",
            "Frequency-_and_Pattern-Reconfigurable_Antenna_Pair_Fed_by_a_Frequency-Swappable_Diplexer.pdf",
        ],
    },
    "05_Gautham_P_Sankar": {
        "starter_cst": ["04b_bias_network_test.cst"],
        "papers": [
            BASE_PAPER_PDF,
            "A_Study_on_THz_Communications_between_LEO_Constellations_and_Earth_Stations.pdf",
            "Flexible_Antennas_for_6G_Communication_and_Harsh_Environments_Design_Materials_Fabrication_Testing_and_AI_ML_Integration.pdf",
            "Reconfigurable_and_Multiband_Graphene_THz_Antenna_Design_Optimized_Using_Machine_Learning - Copy.pdf",
            "Modeling_Plasmonic_Antennas_for_the_Millimeterwave_amp_THz_Range.pdf",
            "Nanomaterial-Based Antenna Study for mmWave Applications.pdf",
        ],
    },
}


def clone_minimal_cst(dst_cst: Path, overwrite: bool = False) -> None:
    """Copy basepaper.cst and its Model/ folder (~4.9 MB) without 350 MB result cache."""
    if dst_cst.exists() and not overwrite:
        return
    dst_cst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(BASE_CST, dst_cst)
    dst_folder = dst_cst.with_suffix("")
    if dst_folder.exists():
        shutil.rmtree(dst_folder)
    dst_folder.mkdir(parents=True, exist_ok=True)
    shutil.copytree(BASE_DIR / "Model", dst_folder / "Model")


def populate_member_folder(member_spec: dict) -> None:
    folder_name = member_spec["folder"]
    m_dir = PHASE2_DIR / folder_name
    models_dir = m_dir / "models"
    tools_dir = m_dir / "materials_and_tools"
    papers_dir = m_dir / "papers"
    results_dir = m_dir / "results"

    for d in (models_dir, tools_dir, papers_dir, results_dir):
        d.mkdir(parents=True, exist_ok=True)

    res_cfg = MEMBER_RESOURCES[folder_name]

    # 1. Starter CST clones
    for cst_name in res_cfg["starter_cst"]:
        clone_minimal_cst(models_dir / cst_name)

    # 2. Shared tools, Kubo data, baseline parameters, Phase 1 report
    shutil.copy2(ROOT / "scripts" / "kubo_graphene.py", tools_dir / "kubo_graphene.py")
    shutil.copy2(ROOT / "scripts" / "cst_driver.py", tools_dir / "cst_driver.py")
    shutil.copy2(ROOT / "Results" / "Phase-2" / "kubo_graphene_260ghz.csv", tools_dir / "kubo_graphene_260ghz.csv")
    shutil.copy2(BASE_DIR / "Model" / "Parameters.json", tools_dir / "Phase1_Baseline_Parameters.json")
    shutil.copy2(ROOT / "Phase-1" / "Results" / "Project_Phase_1_Detailed_Report.md", tools_dir / "Project_Phase_1_Detailed_Report.md")

    kubo_tables_dir = tools_dir / "kubo_cst_tables"
    kubo_graphene.export_cst_impedance_tables(kubo_tables_dir)

    # 3. Curated research papers
    for pdf_name in res_cfg["papers"]:
        src_pdf = PAPERS_DIR / pdf_name
        if not src_pdf.is_file():
            raise FileNotFoundError(f"Missing research paper: {src_pdf}")
        shutil.copy2(src_pdf, papers_dir / pdf_name)

    # 4. Results upload checklist
    req_lines = [
        f"# Upload Results Here — {member_spec['name']} ({member_spec['id']})",
        "",
        "Save and upload ALL simulation CSVs, labeled PNG screenshots/plots, and scripts listed below into this `results/` directory.",
        "Do NOT upload S11-only results; every deliverable row below is required before Stage 2 integration.",
        "",
        "| Deliverable | Target Filename / Path | Acceptance Criteria |",
        "| :--- | :--- | :--- |",
    ]
    for title, path_str, criteria in member_spec["required_results"]:
        req_lines.append(f"| {title} | `{Path(path_str).name}` | {criteria} |")
    (results_dir / "UPLOAD_RESULTS_HERE.md").write_text("\n".join(req_lines) + "\n", encoding="utf-8")

    # 5. Member workspace README
    readme_lines = [
        f"# {member_spec['name']} ({member_spec['id']}) — Phase 2 Workspace",
        "",
        f"**Role:** {member_spec['role']}  ",
        f"**Track:** {member_spec['track']}  ",
        "**Application Focus:** 244–280 GHz Sub-THz Ground Station / ESIM Receiver Element for LEO Links  ",
        "**Deadlines:** Mid-Sprint Dec 21, 2026 | **Stage 1 Due Dec 28, 2026** | **Final Sign-Off Jan 4, 2027**  ",
        f"**Assignment Brief (`.docx`):** `{member_spec['filename']}` *(read this first & give it to your AI agent)*",
        "",
        "## Folder Contents",
        "- **`" + member_spec["filename"] + "`**: Complete 5W+1H specification, anti-drift constraints, IN/OUT scope rules, required outputs, and copy-paste AI agent prompt.",
        "- **`models/`**: Pre-cloned CST Studio Suite 2021 starter project(s) (`" + "`, `".join(res_cfg["starter_cst"]) + "`). Edit ONLY these — never touch `prototypes/basepaper.cst`.",
        "- **`materials_and_tools/`**:",
        "  - `kubo_graphene.py` & `kubo_graphene_260ghz.csv` (verified Kubo conductivity & 20 nm HfO2 gate voltage model)",
        "  - `kubo_cst_tables/` (`Graphene_Zs_*eV_220_290GHz.txt` ready for CST Tabulated Surface Impedance import)",
        "  - `cst_driver.py` (CST 2021 Python 3.6 automation helper)",
        "  - `Phase1_Baseline_Parameters.json` & `Project_Phase_1_Detailed_Report.md`",
        "- **`papers/`**: Curated research papers specific to your track + Base Paper.",
        "- **`results/`**: Upload all exported CSVs and PNG plots here (see `results/UPLOAD_RESULTS_HERE.md`).",
        "",
        "> **CRITICAL REMINDER:** Target band is strictly **244–280 GHz** (CST sweep **220–290 GHz**), on **200 um HR-Si** ($\varepsilon_r = 11.9$), using **Kubo electrostatic graphene tuning** (no PIN diodes/varactors).",
    ]
    (m_dir / "README.md").write_text("\n".join(readme_lines) + "\n", encoding="utf-8")


def main() -> None:
    # Remove old Work_Assignments staging directory if present so no stale duplicates remain
    old_wa = PHASE2_DIR / "Work_Assignments"
    if old_wa.exists():
        shutil.rmtree(old_wa)

    # Remove temporary test clone from prototypes/phase2 if present
    tmp_check = ROOT / "prototypes" / "phase2" / "00_baseline_check"
    tmp_check_cst = ROOT / "prototypes" / "phase2" / "00_baseline_check.cst"
    if tmp_check.exists():
        shutil.rmtree(tmp_check)
    if tmp_check_cst.exists():
        tmp_check_cst.unlink()

    # Generate updated master doc (in Phase-II/) and per-member .docx (in Phase-II/<folder>/)
    docgen.main()

    for m in docgen.MEMBERS:
        populate_member_folder(m)
        print(f"Populated workspace: {PHASE2_DIR / m['folder']}")


if __name__ == "__main__":
    main()
