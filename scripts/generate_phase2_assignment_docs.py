"""Generate master and per-member Phase 2 work assignment .docx documents for Project Artemis.

Each generated document includes:
1. Full 5W + 1H breakdown (Who, What, Why, Where, When, How)
2. Locked baseline architecture, exact CST coordinates, materials, and solver rules
3. Non-negotiable constraints & anti-drift guardrails (preventing external AI agents from derailing the project)
4. Exact in-scope vs. out-of-scope boundaries and cross-member handoff contracts
5. Required results, quantitative pass/fail KPIs, plots, CSVs, and CST file deliverables
6. Ready-to-use copy-paste AI Agent Briefing Prompt tailored to the assignment
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import docx
from docx import Document
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_ALIGN_VERTICAL
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement, parse_xml
from docx.oxml.ns import nsdecls, qn
from docx.shared import Inches, Pt, RGBColor


OUT_DIR = Path(r"c:\Users\Aswin\Local Drive\artemis\Phase-II")

# Brand Palette
NAVY = RGBColor(0x1B, 0x36, 0x5D)
BLUE = RGBColor(0x00, 0x66, 0x99)
DARK_TEXT = RGBColor(0x1F, 0x29, 0x37)
MUTED_TEXT = RGBColor(0x4B, 0x55, 0x63)
RED_ACCENT = RGBColor(0x99, 0x1B, 0x1B)
GREEN_ACCENT = RGBColor(0x06, 0x5F, 0x46)


# ---------------------------------------------------------------------------
# XML / Styling Helpers
# ---------------------------------------------------------------------------

def set_cell_shading(cell: Any, hex_color: str) -> None:
    shading = parse_xml(f'<w:shd {nsdecls("w")} w:fill="{hex_color}"/>')
    cell._tc.get_or_add_tcPr().append(shading)


def set_cell_margins(cell: Any, top: int = 80, bottom: int = 80, left: int = 120, right: int = 120) -> None:
    tcPr = cell._tc.get_or_add_tcPr()
    tcMar = OxmlElement("w:tcMar")
    for name, val in (("top", top), ("bottom", bottom), ("left", left), ("right", right)):
        node = OxmlElement(f"w:{name}")
        node.set(qn("w:w"), str(val))
        node.set(qn("w:type"), "dxa")
        tcMar.append(node)
    tcPr.append(tcMar)


def set_table_borders(table: Any, color: str = "CBD5E1", sz: str = "4") -> None:
    tblPr = table._tbl.tblPr
    borders = parse_xml(
        f'<w:tblBorders {nsdecls("w")}>'
        f'<w:top w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'<w:bottom w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'<w:left w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'<w:right w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'<w:insideH w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'<w:insideV w:val="single" w:sz="{sz}" w:space="0" w:color="{color}"/>'
        f'</w:tblBorders>'
    )
    tblPr.append(borders)


def fix_table_widths(table: Any, widths_inches: list[float]) -> None:
    """Enforce exact column widths in Word via fixed layout and gridCol/tcW."""
    table.autofit = False
    tblPr = table._tbl.tblPr
    total_dxa = int(round(sum(widths_inches) * 1440))
    tblPr.append(parse_xml(f'<w:tblW {nsdecls("w")} w:w="{total_dxa}" w:type="dxa"/>'))
    tblPr.append(parse_xml(f'<w:tblLayout {nsdecls("w")} w:type="fixed"/>'))
    for idx, w_in in enumerate(widths_inches):
        table.columns[idx].width = Inches(w_in)
    for row in table.rows:
        for idx, w_in in enumerate(widths_inches):
            row.cells[idx].width = Inches(w_in)


def configure_document(doc: Document, header_label: str) -> None:
    for section in doc.sections:
        section.top_margin = Inches(0.7)
        section.bottom_margin = Inches(0.7)
        section.left_margin = Inches(0.75)
        section.right_margin = Inches(0.75)
        section.different_first_page_header_footer = True

        header = section.header
        hp = header.paragraphs[0]
        hp.alignment = WD_ALIGN_PARAGRAPH.RIGHT
        hrun = hp.add_run(f"Project Artemis (Phase 2)  |  {header_label}")
        hrun.font.name = "Calibri"
        hrun.font.size = Pt(8.5)
        hrun.font.color.rgb = MUTED_TEXT

        footer = section.footer
        fp = footer.paragraphs[0]
        fp.alignment = WD_ALIGN_PARAGRAPH.CENTER
        frun = fp.add_run("SOE, CUSAT — Multi-Reconfigurable Off-Chip Sub-THz Ground Station Antenna (244–280 GHz) — Phase 2 Specification")
        frun.font.name = "Calibri"
        frun.font.size = Pt(8.5)
        frun.font.color.rgb = MUTED_TEXT

    normal = doc.styles["Normal"]
    normal.font.name = "Calibri"
    normal.font.size = Pt(10.5)
    normal.font.color.rgb = DARK_TEXT
    normal.paragraph_format.space_after = Pt(4)
    normal.paragraph_format.line_spacing = 1.15


def add_banner(doc: Document, title: str, subtitle: str, meta_rows: list[tuple[str, str]]) -> None:
    tbl = doc.add_table(rows=1, cols=1)
    tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    fix_table_widths(tbl, [7.0])
    cell = tbl.cell(0, 0)
    set_cell_shading(cell, "1B365D")
    set_cell_margins(cell, top=160, bottom=160, left=200, right=200)

    p1 = cell.paragraphs[0]
    p1.paragraph_format.space_after = Pt(3)
    r1 = p1.add_run(title)
    r1.bold = True
    r1.font.name = "Calibri"
    r1.font.size = Pt(16)
    r1.font.color.rgb = RGBColor(0xFF, 0xFF, 0xFF)

    p2 = cell.add_paragraph()
    p2.paragraph_format.space_after = Pt(0)
    r2 = p2.add_run(subtitle)
    r2.font.name = "Calibri"
    r2.font.size = Pt(10.5)
    r2.font.color.rgb = RGBColor(0xBF, 0xDB, 0xFE)

    doc.add_paragraph().paragraph_format.space_after = Pt(2)

    meta_tbl = doc.add_table(rows=len(meta_rows), cols=2)
    meta_tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    set_table_borders(meta_tbl, color="CBD5E1", sz="4")
    for idx, (k, v) in enumerate(meta_rows):
        row = meta_tbl.rows[idx]
        c0, c1 = row.cells[0], row.cells[1]
        set_cell_shading(c0, "F1F5F9")
        set_cell_shading(c1, "FFFFFF" if idx % 2 == 0 else "F8FAFC")
        set_cell_margins(c0, 60, 60, 100, 100)
        set_cell_margins(c1, 60, 60, 100, 100)
        p0 = c0.paragraphs[0]
        p0.paragraph_format.space_after = Pt(0)
        rk = p0.add_run(k)
        rk.bold = True
        rk.font.size = Pt(9.5)
        rk.font.color.rgb = NAVY
        p_val = c1.paragraphs[0]
        p_val.paragraph_format.space_after = Pt(0)
        rv = p_val.add_run(v)
        rv.font.size = Pt(9.5)
        rv.font.color.rgb = DARK_TEXT
    fix_table_widths(meta_tbl, [2.0, 5.0])


def add_h1(doc: Document, text: str) -> None:
    p = doc.add_paragraph()
    p.paragraph_format.space_before = Pt(12)
    p.paragraph_format.space_after = Pt(4)
    p.paragraph_format.keep_with_next = True
    pPr = p._p.get_or_add_pPr()
    pBdr = parse_xml(
        f'<w:pBdr {nsdecls("w")}><w:bottom w:val="single" w:sz="8" w:space="2" w:color="1B365D"/></w:pBdr>'
    )
    pPr.append(pBdr)
    r = p.add_run(text)
    r.bold = True
    r.font.name = "Calibri"
    r.font.size = Pt(13)
    r.font.color.rgb = NAVY


def add_h2(doc: Document, text: str) -> None:
    p = doc.add_paragraph()
    p.paragraph_format.space_before = Pt(8)
    p.paragraph_format.space_after = Pt(3)
    p.paragraph_format.keep_with_next = True
    r = p.add_run(text)
    r.bold = True
    r.font.name = "Calibri"
    r.font.size = Pt(11)
    r.font.color.rgb = BLUE


def add_callout(doc: Document, title: str, bullets: list[str], kind: str = "warn") -> None:
    if kind == "warn":
        bg, border, title_color = "FEF2F2", "B91C1C", RED_ACCENT
    elif kind == "success":
        bg, border, title_color = "ECFDF5", "047857", GREEN_ACCENT
    else:
        bg, border, title_color = "EFF6FF", "1D4ED8", NAVY

    tbl = doc.add_table(rows=1, cols=1)
    tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    fix_table_widths(tbl, [7.0])
    cell = tbl.cell(0, 0)
    set_cell_shading(cell, bg)
    set_cell_margins(cell, top=90, bottom=90, left=140, right=140)
    tcPr = cell._tc.get_or_add_tcPr()
    borders = parse_xml(
        f'<w:tcBorders {nsdecls("w")}>'
        f'<w:top w:val="single" w:sz="4" w:space="0" w:color="{border}"/>'
        f'<w:bottom w:val="single" w:sz="4" w:space="0" w:color="{border}"/>'
        f'<w:left w:val="single" w:sz="18" w:space="0" w:color="{border}"/>'
        f'<w:right w:val="single" w:sz="4" w:space="0" w:color="{border}"/>'
        f'</w:tcBorders>'
    )
    tcPr.append(borders)

    tp = cell.paragraphs[0]
    tp.paragraph_format.space_after = Pt(3)
    tr = tp.add_run(title)
    tr.bold = True
    tr.font.size = Pt(10)
    tr.font.color.rgb = title_color

    for item in bullets:
        bp = cell.add_paragraph()
        bp.paragraph_format.space_after = Pt(2)
        bp.paragraph_format.left_indent = Inches(0.18)
        bp.paragraph_format.first_line_indent = Inches(-0.14)
        br = bp.add_run(f"• {item}")
        br.font.size = Pt(9.5)
        br.font.color.rgb = DARK_TEXT

    doc.add_paragraph().paragraph_format.space_after = Pt(2)


def add_styled_table(
    doc: Document,
    headers: list[str],
    rows: list[list[str]],
    col_widths: list[float] | None = None,
    bold_first_col: bool = True,
) -> None:
    tbl = doc.add_table(rows=len(rows) + 1, cols=len(headers))
    tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    set_table_borders(tbl, color="CBD5E1", sz="4")

    # Header row
    hdr_row = tbl.rows[0]
    trPr = hdr_row._tr.get_or_add_trPr()
    trPr.append(parse_xml(f'<w:tblHeader {nsdecls("w")}/>'))
    for c_idx, h_text in enumerate(headers):
        cell = hdr_row.cells[c_idx]
        if col_widths:
            cell.width = Inches(col_widths[c_idx])
        set_cell_shading(cell, "1B365D")
        set_cell_margins(cell, 70, 70, 90, 90)
        cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
        p = cell.paragraphs[0]
        p.paragraph_format.space_after = Pt(0)
        r = p.add_run(h_text)
        r.bold = True
        r.font.size = Pt(9.2)
        r.font.color.rgb = RGBColor(0xFF, 0xFF, 0xFF)

    # Data rows
    for r_idx, row_vals in enumerate(rows):
        row = tbl.rows[r_idx + 1]
        trPr_r = row._tr.get_or_add_trPr()
        trPr_r.append(parse_xml(f'<w:cantSplit {nsdecls("w")}/>'))
        bg = "FFFFFF" if r_idx % 2 == 0 else "F8FAFC"
        for c_idx, val in enumerate(row_vals):
            cell = row.cells[c_idx]
            if col_widths:
                cell.width = Inches(col_widths[c_idx])
            set_cell_shading(cell, bg)
            set_cell_margins(cell, 60, 60, 90, 90)
            p = cell.paragraphs[0]
            p.paragraph_format.space_after = Pt(0)
            r = p.add_run(val)
            r.font.size = Pt(9.0)
            if bold_first_col and c_idx == 0:
                r.bold = True
                r.font.color.rgb = NAVY
            else:
                r.font.color.rgb = DARK_TEXT

    if col_widths:
        fix_table_widths(tbl, col_widths)

    doc.add_paragraph().paragraph_format.space_after = Pt(3)


def add_bullets(doc: Document, items: list[str]) -> None:
    for item in items:
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Inches(0.24)
        p.paragraph_format.first_line_indent = Inches(-0.15)
        p.paragraph_format.space_after = Pt(2.5)
        if ":" in item and item.index(":") < 45:
            lead, rest = item.split(":", 1)
            r1 = p.add_run(f"• {lead}:")
            r1.bold = True
            r1.font.size = Pt(10)
            r1.font.color.rgb = NAVY
            r2 = p.add_run(rest)
            r2.font.size = Pt(10)
        else:
            r = p.add_run(f"• {item}")
            r.font.size = Pt(10)


def add_code_block(doc: Document, title: str, text: str) -> None:
    tbl = doc.add_table(rows=1, cols=1)
    tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    fix_table_widths(tbl, [7.0])
    cell = tbl.cell(0, 0)
    set_cell_shading(cell, "F1F5F9")
    set_cell_margins(cell, top=90, bottom=90, left=130, right=130)
    set_table_borders(tbl, color="94A3B8", sz="6")

    p0 = cell.paragraphs[0]
    p0.paragraph_format.space_after = Pt(4)
    r0 = p0.add_run(title)
    r0.bold = True
    r0.font.size = Pt(9.5)
    r0.font.color.rgb = NAVY

    for line in text.strip().splitlines():
        p = cell.add_paragraph()
        p.paragraph_format.space_after = Pt(1.5)
        p.paragraph_format.line_spacing = 1.08
        r = p.add_run(line)
        r.font.name = "Consolas"
        r.font.size = Pt(8.5)
        r.font.color.rgb = DARK_TEXT

    doc.add_paragraph().paragraph_format.space_after = Pt(3)


# ---------------------------------------------------------------------------
# Shared Technical Baseline & Anti-Drift Specification
# ---------------------------------------------------------------------------

GLOBAL_CONSTRAINTS = [
    "NEVER modify Phase 1 baseline files (prototypes/basepaper.cst or Phase-1/Phase-I Report/*). Work ONLY inside your assigned folder Phase-II/<Your_Folder>/ using the cloned starter model in models/.",
    "STRICT FREQUENCY LOCK: Target operating window is 244–280 GHz (Sub-THz, centered near 260 GHz); CST simulation sweep MUST remain 220–290 GHz. Do NOT drift to 28 GHz Ka-band, 5.8 GHz, or 1–10 THz optical regimes.",
    "STRICT TUNING MECHANISM LOCK: All dynamic reconfiguration MUST use electrostatic graphene chemical potential modulation (mu_c = 0.0 to 1.0 eV). NEVER introduce PIN diodes, varactors, RF-MEMS, or mechanical switches (they fail >200 GHz).",
    "STRICT MAIN SUBSTRATE & COORDINATE LOCK (OFF-CHIP QUARTZ): Main off-chip substrate is 3.0 x 3.0 x 0.10 mm Fused Silica / Quartz (eps_r = 3.78, tanD = 0.0004 @ 250 GHz, smooth <1 nm RMS surface for CVD graphene & ALD HfO2) over X = [-1.5, 1.5] mm, Y = [-1.5, 1.5] mm, Z = [0, 0.10] mm. Units MUST stay mm and GHz.",
    "STRICT GRAPHENE PHYSICS LOCK: All graphene surface conductivities / surface impedances MUST come from materials_and_tools/kubo_graphene.py and materials_and_tools/kubo_cst_tables/*.txt (e^{+j*omega*t} convention, Z_s = R_s + j*X_s with X_s > 0, T = 300 K, default tau = 1.0 ps, sensitivity check tau = 0.5 ps). Never invent arbitrary sigma values or use old 28.5 GHz Ka-band tables.",
    "PHASE 1 BUGS THAT MUST NOT REAPPEAR: (1) Keep CPW ground length L_gnd < L_feed (clearance gap >= 100 um, e.g. L_gnd = 1.15 mm vs L_feed = 1.25 mm) so the patch NEVER shorts to CPW ground; (2) Keep waveguide port at Y = -1.5 mm with 50 Ohm normalization and NumberOfModes = 2 (port_h ~ 0.35 mm) to avoid the 267 GHz higher-order glitch.",
    "NO UNILATERAL CROSS-TRACK EDITS: Only modify the geometry layers/components explicitly assigned to your IN-SCOPE track. If an external AI agent suggests changing another member's parameters, STOP and escalate to Aswin (Lead).",
    "MANDATORY FULL-METRIC REPORTING: Never submit S11-only results. Save ALL required CSVs, labeled PNG plots, and solved CST files inside your folder's results/ directory (Phase-II/<Your_Folder>/results/), including S11, 3D Realized Gain, Directivity, Rad/Tot Efficiency, and Axial Ratio (where applicable).",
]

BASELINE_TABLE_ROWS = [
    ["CST Units & Solver", "mm, GHz, ns, Kelvin | HF Frequency Domain Solver (Tetrahedral, 2nd-order, Adaptive Mesh, Open/Expanded Open BCs)"],
    ["Frequency Sweep & Window", "Sweep: 220.0 – 290.0 GHz | Target Sub-THz LEO atmospheric window: 244.0 – 280.0 GHz (center ~260 GHz)"],
    ["Main Off-Chip Substrate", "component1:substrate | Fused Silica / Quartz (eps_r = 3.78, tanD = 0.0004 @ 250 GHz) | 3.0 x 3.0 x 0.10 mm (X: -1.5..1.5, Y: -1.5..1.5, Z: 0..0.10 mm)"],
    ["CPW Signal Feed", "component1:feed | Annealed Cu/Au (t_metal = 0.002 mm = 2 um) | Starting nom. W_feed = 0.20 mm (alt 0.24), L_feed = 1.25 mm (Y: -1.5..-0.25), Z0 ~ 49.5 Ohm"],
    ["CPW Ground Planes", "component1:cpw_gnd_left & right | g_cpw = 0.015 mm (alt 0.020), L_gnd = 1.15 mm -> MUST keep >= 100 um gap to patch!"],
    ["Graphene Patch (Phase 2 Nom.)", "component1:patch | Starting nom. W_patch = 0.37 mm, L_patch = 0.24 mm (tune in CST for Xs>0) | Z: 0.10..0.102 mm"],
    ["Waveguide Port 1", "ymin face (Y = -1.5 mm) | port_w = 0.24 mm, port_h = 0.35 mm (Phase 1 fix), 2 modes, 50 Ohm auto-normalized"],
    ["Graphene Kubo Table (260 GHz)", "mu_c=0.0 eV -> Zs=239.8+j381.6 Ohm (Vg=0 V) | 0.5 eV -> Zs=17.0+j27.8 Ohm (Vg=3.16 V) | 1.0 eV -> Zs=8.5+j13.9 Ohm"],
    ["Phase 1 On-Chip Ref. (Untouched)", "HR-Si (eps_r=11.9, 0.20 mm) | LP fixed | f_r = 246.5 / 268.5 / 270.5 GHz | G_real = 3.35–5.00 dBi | eta_rad = 45.7–58.0% | Back-lobe tilt"],
]

MASTER_SCHEDULE_ROWS = [
    ["Stage 0 (Dec 14–16)", "All Members + Aswin", "Verify Phase-II/01..05/ folders, starter CST clones & Kubo tables", "Frozen baseline check & parameter lock"],
    ["Mid-Sprint (Dec 21, 2026)", "Fidhil, Fathima, Gautham G, Gautham P", "Share initial geometry & preliminary curves (AMC phase / CP / steering / bias)", "No port glitches or ground shorts; band locked 244–280 GHz"],
    ["Stage 1 HARD DEADLINE (Dec 28, 2026)", "All 4 Track Leads", "Complete standalone CST models & upload ALL CSVs + PNGs to results/", "All track KPIs met (Eff>=75%, Gain>10.5 dBi, AR<3 dB, +/-35 deg, Vg<=3.3 V)"],
    ["Stage 2A–2C (Dec 29–Jan 2)", "Aswin + Track Leads", "Sequential integration into 05_artemis_phase2_final.cst (DGS+AMC -> CP -> Steering)", "Preserved combined Gain, AR < 3 dB, and +/-35 deg steering"],
    ["Stage 2D / FINAL SIGN-OFF (Jan 4, 2027)", "Aswin + Gautham P + All", "Integrate 20 nm HfO2 + polysilicon bias, full sweep & Ground-Rx LEO link budget", "Complete Phase 2 verification pack & array-scaled Ground-Rx link margin"],
]


# ---------------------------------------------------------------------------
# Per-Member Detailed Assignment Specifications (All 5W+1H + Results + Prompt)
# ---------------------------------------------------------------------------

MEMBERS: list[dict[str, Any]] = [
    {
        "folder": "01_Aswin_VA",
        "filename": "01_Aswin_VA_Work_Assignment.docx",
        "id": "M1",
        "name": "Aswin V A",
        "role": "Team Lead, System Architect, Automation & Final Integration",
        "track": "Master Integration, CST Automation & Full Co-Simulation (Milestone 0 & 4)",
        "cst_files": "Phase-II/01_Aswin_VA/models/00_baseline_check.cst, Phase-II/01_Aswin_VA/models/05_artemis_phase2_final.cst",
        "5w1h": [
            ("WHO", "Aswin V A (Team Lead & System Integrator). Receives verified subsystem geometries/CSVs from Fidhil (DGS+AMC), Fathima (CP gating), Gautham G (beam-steering), and Gautham P (bias network + link budget); enforces global architectural consistency across all 5 members."),
            ("WHAT", "Maintain the Python/CST automation stack (kubo_graphene.py, cst_driver.py), lock shared dimensional/material interfaces, verify Phase 1 baseline export, and sequentially integrate all 4 subsystem designs into the unified co-simulated Phase 2 antenna (05_artemis_phase2_final.cst)."),
            ("WHY", "Combining 4 independent electromagnetic modifications (DGS+AMC, dual-gate CP, parasitic directors, HfO2 bias chokes) creates strong mutual coupling on a 3x3 mm off-chip Quartz substrate. Without centralized parameter locking, automated state sweeps, and sequential merge verification, subsystem optimizations will detune each other."),
            ("WHERE", "Member Workspace: Phase-II/01_Aswin_VA/ (models/, materials_and_tools/, papers/, results/) | Repo Scripts: scripts/cst_driver.py, scripts/kubo_graphene.py | Final Outputs: Phase-II/01_Aswin_VA/results/ & Results/Phase-2/."),
            ("WHEN", "Stage 0 (Dec 14–16): baseline verification; Mid-Sprint Check (Dec 21, 2026); Stage 1 Gate (Dec 28, 2026); Stage 2 Sequential Merge (Dec 29–Jan 2); Final Ground-Station Sign-Off (Jan 4, 2027)."),
            ("HOW", "Use CST 2021 bundled Python 3.6 (cst.interface / cst.results) and VBA history macros via cst_driver.py to clone, parameterize, run multi-state sweeps, and extract S11, AR, Gain, Directivity, and Efficiency into standardized CSVs and comparative charts."),
        ],
        "in_scope": [
            "Extend scripts/cst_driver.py to support run_id selection (for parameter sweeps), farfield gain/efficiency/AR export, and automated multi-state batch solving.",
            "Export clean Phase 1 baseline reference curves (S11, Gain, Rad/Tot Efficiency) from prototypes/basepaper.cst into Phase-II/01_Aswin_VA/results/baseline_*.csv.",
            "Maintain the master parameter dictionary and coordinate lock table for all 4 subsystem tracks.",
            "Gate-check each member's standalone .cst model against their KPI criteria before merging.",
            "Execute Stage 2 sequential integration (2A DGS+AMC -> 2B CP patch -> 2C Parasitic strips -> 2D HfO2+Polysilicon bias) in models/05_artemis_phase2_final.cst, re-running TRF optimization if center resonance shifts outside 244–280 GHz.",
            "Compile the master Phase 1 vs. Phase 2 benchmark table and consolidated plots for the final Phase 2 report and viva.",
        ],
        "out_of_scope": [
            "Do NOT bypass a teammate's subsystem design with ad-hoc geometry hacks; log interface adjustments and sync with the owning member.",
            "Do NOT modify prototypes/basepaper.cst or Phase-1/Phase-I Report files.",
            "Do NOT relax any Phase 2 KPI threshold (e.g. accepting AR > 3 dB or efficiency < 75%) without documented root-cause analysis and team sign-off.",
        ],
        "steps": [
            "Update materials_and_tools/cst_driver.py (and repo scripts/cst_driver.py) to add 1D Axial Ratio / Efficiency / Peak Gain export helpers.",
            "Open your pre-cloned starter models/00_baseline_check.cst, run a clean single-state verification solve (run_id=0), and export baseline reference metrics to results/.",
            "Share the 220–290 GHz Kubo CSV & CST impedance tables (already staged in every member's materials_and_tools/kubo_cst_tables/).",
            "Perform Integration 2A: Import Fidhil's verified DGS+AMC geometry into 05_artemis_phase2_final.cst and verify S11, Gain > 10.5 dBi, Efficiency >= 75%.",
            "Perform Integration 2B: Apply Fathima's CP gating cuts and (mu_cx, mu_cy) states; re-tune gap/bias offsets to preserve AR < 3 dB over the AMC backing.",
            "Perform Integration 2C: Place Gautham G's parasitic graphene strips; sweep (mu_L, mu_R) in {0.0, 1.0} eV and verify +/-30 to +/-40 deg beam steering.",
            "Perform Integration 2D: Integrate Gautham P's 20 nm HfO2 + high-R polysilicon bias lines; run final full-matrix verification and generate comparative Phase 1 vs Phase 2 report charts.",
        ],
        "required_results": [
            ["Automated Baseline Extraction", "Phase-II/01_Aswin_VA/results/baseline_s11.csv + baseline_metrics.csv", "Exact match with Phase 1 reported resonances (246.5, 268.5, 270.5 GHz)"],
            ["Unified Co-Simulated CST Model", "Phase-II/01_Aswin_VA/models/05_artemis_phase2_final.cst", "Zero port glitches, zero ground shorts, mesh converged (<0.01 delta S)"],
            ["Multi-State Performance Matrix", "Phase-II/01_Aswin_VA/results/final_state_matrix.csv", "Covers Freq x Pol (LP/LHCP/RHCP) x Scan (-35/0/+35 deg): S11 < -10 dB, AR < 3 dB, Gain > 10.5 dBi, eta_rad >= 75%"],
            ["Phase 1 vs. Phase 2 Benchmark Plots", "Phase-II/01_Aswin_VA/results/fig_comparison_*.png", "Overlaid S11, Gain vs Freq, Efficiency vs Freq, AR vs Freq, and Polar Steering Cuts"],
        ],
        "agent_prompt": """You are the Lead Systems & CST Automation Agent for Project Artemis (Phase 2), working for Aswin V A.
WORKSPACE: c:\\Users\\Aswin\\Local Drive\\artemis\\Phase-II\\01_Aswin_VA
GOAL: Maintain automation scripts (materials_and_tools/cst_driver.py, kubo_graphene.py), verify baseline reference exports, enforce global architecture locks, and sequentially integrate the 4 verified subsystem models into models/05_artemis_phase2_final.cst. Save all outputs in results/.

NON-NEGOTIABLE CONSTRAINTS (NEVER VIOLATE):
1. Never modify ../../prototypes/basepaper.cst or ../../Phase-1/Phase-I Report/*. Work only inside Phase-II/01_Aswin_VA/models/ and scripts/.
2. Keep frequency band strictly 244–280 GHz (sweep 220–290 GHz), units mm/GHz, 50 Ohm waveguide port (2 modes), HF Frequency Domain Solver (Tetrahedral).
3. Keep main off-chip substrate as 3.0x3.0x0.10 mm Fused Silica/Quartz (eps_r=3.78, tanD=0.0004) and CPW clearance L_gnd < L_feed (>= 100 um gap).
4. All graphene conductivities/surface impedances must come from materials_and_tools/kubo_graphene.py (e^{+j*omega*t} convention). Never use PIN diodes or varactors.
5. Do not report S11 alone; always export S11, Realized Gain, Directivity, Rad/Tot Efficiency, and Axial Ratio into results/.

FIRST TASK: Upgrade cst_driver.py to support run_id lookup and farfield metric extraction, validate models/00_baseline_check.cst, and export baseline CSVs to results/.""",
    },
    {
        "folder": "02_Fidhil_Ashraf",
        "filename": "02_Fidhil_Ashraf_Work_Assignment.docx",
        "id": "M2",
        "name": "Fidhil Ashraf",
        "role": "Metasurface & Surface-Wave Suppression Lead (Objective 3)",
        "track": "DGS Ground Slots + AMC Metasurface Backing (Milestone 1)",
        "cst_files": "Phase-II/02_Fidhil_Ashraf/models/01_amc_unitcell.cst, Phase-II/02_Fidhil_Ashraf/models/02_dgs_amc_antenna.cst",
        "5w1h": [
            ("WHO", "Fidhil Ashraf. Reports verified DGS + AMC geometry parameters and performance to Aswin (Lead) for Stage 2A integration; provides the bottom reflection environment that Fathima and Gautham G's top-layer designs must operate above."),
            ("WHAT", "Design (1) a periodic Artificial Magnetic Conductor (AMC) unit cell exhibiting 0 deg (+/- 90 deg) reflection phase across 244–280 GHz, and (2) periodic sub-wavelength Defected Ground Structure (DGS) slots / backing beneath the 100 um off-chip Fused Silica/Quartz substrate to suppress residual substrate modes and backward radiation."),
            ("WHY", "Phase 1 CST diagnostics proved that the unbacked on-chip 200 um HR-Si design (eps_r = 11.9, h/lambda_g ~ 0.6) radiated heavily into the -Z substrate hemisphere (main lobe theta = 122–127 deg), trapping >50–70% of power, limiting realized gain to 3.35–5.00 dBi and efficiency to 45.7–58.0%. For a Ground Station / ESIM receiver, -Z leakage picks up 290 K ground thermal noise and multipath interference—requiring FTBR > 15 dB, efficiency >= 75%, and gain > 10.5 dBi."),
            ("WHERE", "Your Workspace: Phase-II/02_Fidhil_Ashraf/ | Starter Model: models/02_dgs_amc_antenna.cst | Unit Cell: models/01_amc_unitcell.cst | Tools & Kubo Tables: materials_and_tools/ | Papers: papers/ | Upload ALL results to: Phase-II/02_Fidhil_Ashraf/results/."),
            ("WHEN", "Mid-Sprint Check (Dec 21, 2026): verified 01_amc_unitcell.cst (+/-90 deg reflection phase across 244–280 GHz). Stage 1 HARD DEADLINE (Dec 28, 2026): completed 02_dgs_amc_antenna.cst + all CSV/PNGs uploaded to results/. Stage 2A merge: Dec 29, 2026."),
            ("HOW", "Use Floquet / Unit-Cell boundaries with Zmax Floquet port de-embedded to the AMC surface for 01_amc_unitcell.cst. Then tile a finite NxN AMC array (e.g., 5x5 or 6x6 within/aligned to 3.0x3.0 mm footprint) on Rogers RT/duroid 5880 (eps_r = 2.20, tanD = 0.0009, h = 100 um) or Fused Quartz (eps_r = 3.78) beneath the 100 um Fused Silica/Quartz substrate + DGS ground slots in 02_dgs_amc_antenna.cst."),
        ],
        "in_scope": [
            "Design and optimize the AMC unit cell (square patch, Jerusalem cross, or slotted square) in 01_amc_unitcell.cst for 0 deg reflection phase centered near 260–262 GHz and +/-90 deg phase bandwidth covering 244–280 GHz.",
            "Choose and validate the AMC backing dielectric from the approved Phase 1 Appendix B list: Rogers RT/duroid 5880 (eps_r = 2.20, tanD = 0.0009, h_amc ~ 80–150 um) or Fused Quartz (eps_r = 3.78, tanD = 0.0001).",
            "Add periodic DGS slots (dumbbell/split-ring/meander slots) to suppress TM0 surface wave propagation without breaking the CPW 50 Ohm ground return path near the port.",
            "Evaluate finite AMC array size (e.g., 4x4, 5x5, 6x6) and spacing/air-gap or adhesive layer beneath Z = 0 of the Quartz substrate to redirect the -Z lobe into +Z broadside (theta = 0 deg).",
        ],
        "out_of_scope": [
            "Do NOT segment, truncate, or cut the top graphene patch (component1:patch) — keep it as the unsegmented baseline radiator (polarization is Fathima's track).",
            "Do NOT add parasitic side strips beside the patch (beam steering is Gautham G's track).",
            "Do NOT alter the off-chip Quartz substrate dimensions (3.0 x 3.0 x 0.10 mm), CPW feed width/gap, or waveguide port settings.",
            "Do NOT use PIN diodes or active lumped switches inside the AMC unit cells.",
        ],
        "steps": [
            "Create Phase-II/02_Fidhil_Ashraf/models/01_amc_unitcell.cst: set unit-cell BCs in X and Y, PEC at Zmin, Open (add space) + Floquet port at Zmax de-embedded to top of AMC metal.",
            "Sweep AMC cell periodicity P (typically ~0.25–0.45 mm at 260 GHz, < lambda_0/2) and patch gap g_amc until reflection phase S11_phase crosses 0 deg at ~260 GHz and stays within [-90 deg, +90 deg] across 244–280 GHz.",
            "Export unit-cell reflection phase & magnitude CSV (results/M2_amc_reflection_phase.csv) and save plot in results/.",
            "Open your pre-cloned starter models/02_dgs_amc_antenna.cst (keep baseline patch at fixed test conductivity mu_c = 0.5 eV from materials_and_tools/kubo_cst_tables/).",
            "Add DGS slots + finite NxN AMC backing layer + bottom copper/gold AMC ground plane at Z <= 0 (verify no port collision at Y = -1.5 mm!).",
            "Run HF Frequency Domain simulation (220–290 GHz) with farfield monitors at 246.5, 260, 268.5, 270.5 GHz and optimize backing thickness/DGS dimensions for max Gain and Radiation Efficiency.",
        ],
        "required_results": [
            ["AMC Unit-Cell Reflection Phase", "Phase-II/02_Fidhil_Ashraf/results/M2_amc_reflection_phase.csv & .png", "0 deg crossing in 258–265 GHz; [-90, +90] deg bandwidth >= 244–280 GHz; |S11| >= -0.5 dB"],
            ["S11 Return Loss (Backed Antenna)", "Phase-II/02_Fidhil_Ashraf/results/M2_dgs_amc_s11.csv & .png", "S11 < -10 dB across target band (min <= -20 dB near 260 GHz)"],
            ["Radiation & Total Efficiency", "Phase-II/02_Fidhil_Ashraf/results/M2_dgs_amc_efficiency.csv", "Radiation Efficiency eta_rad >= 75% (up from 45.7–58.0% / <=28%) across 244–280 GHz"],
            ["Peak Realized Gain & Pattern", "Phase-II/02_Fidhil_Ashraf/results/M2_dgs_amc_farfield_*.png", "Peak Realized Gain > 10.5 dBi in +Z broadside (theta ~ 0 deg); Front-to-Back Ratio > 15 dB; SLL < -10 dB"],
            ["Surface Wave / E-Field Proof", "Phase-II/02_Fidhil_Ashraf/results/M2_efield_suppression.png", "Before vs. After cross-section E-field showing suppressed substrate edge/backside leakage"],
        ],
        "agent_prompt": """You are the Metasurface & DGS Design Agent for Project Artemis (Phase 2), working for Fidhil Ashraf.
WORKSPACE: c:\\Users\\Aswin\\Local Drive\\artemis\\Phase-II\\02_Fidhil_Ashraf
GOAL: Suppress substrate wave leakage in the 100 um off-chip Fused Silica/Quartz antenna by designing (1) an AMC unit cell (models/01_amc_unitcell.cst) with 0 +/- 90 deg reflection phase across 244–280 GHz, and (2) DGS slots + finite AMC backing (starter model: models/02_dgs_amc_antenna.cst) achieving Rad. Efficiency >= 75%, Peak Realized Gain > 10.5 dBi, and broadside theta ~ 0 deg radiation. Upload all CSVs/PNGs to results/.

NON-NEGOTIABLE CONSTRAINTS (NEVER VIOLATE):
1. Work ONLY inside Phase-II/02_Fidhil_Ashraf/models/. Never edit ../../prototypes/basepaper.cst.
2. Frequency band is STRICTLY 244–280 GHz (sweep 220–290 GHz), units mm/GHz, HF Frequency Domain Solver.
3. Do NOT modify the top graphene patch geometry, add parasitic side strips, or change Fused Silica/Quartz (3.0x3.0x0.10 mm, eps_r=3.78, tanD=0.0004).
4. Keep CPW ground length L_gnd < L_feed (>= 100 um clearance to patch) and keep Waveguide Port 1 at Y = -1.5 mm (50 Ohm, 2 modes) clear of any bottom ground shorting.
5. Approved AMC backing substrates ONLY: Rogers RT/duroid 5880 (eps_r=2.20, tanD=0.0009) or Fused Quartz (eps_r=3.78, tanD=0.0001). Passive metallic/graphene AMC cells only—no PIN diodes. Use graphene data from materials_and_tools/kubo_cst_tables/.
6. Save ALL required plots/CSVs into results/: AMC reflection phase, S11, Rad/Tot Efficiency, 3D Gain, E/H polar cuts, and FTBR > 15 dB.""",
    },
    {
        "folder": "03_Fathima_Fitha",
        "filename": "03_Fathima_Fitha_Work_Assignment.docx",
        "id": "M3",
        "name": "Fathima Fitha",
        "role": "Circular Polarization & Asymmetric Gating Lead (Objective 1)",
        "track": "Dynamic LP / LHCP / RHCP Reconfigurability via Asymmetric Gating (Milestone 2)",
        "cst_files": "Phase-II/03_Fathima_Fitha/models/03_cp_asymmetric_gate.cst",
        "5w1h": [
            ("WHO", "Fathima Fitha. Works in parallel on the cloned baseline geometry and delivers the verified dual-gated/segmented graphene patch topology and (mu_cx, mu_cy) switching table to Aswin (Lead) for Stage 2B integration onto the DGS+AMC stack."),
            ("WHAT", "Transform the linearly polarized baseline graphene patch into a dynamically polarization-reconfigurable radiator switching between Linear Polarization (LP), Left-Hand Circular Polarization (LHCP), and Right-Hand Circular Polarization (RHCP) via asymmetric electrostatic gating (mu_cx != mu_cy)."),
            ("WHY", "A sub-THz LEO Ground Station / ESIM terminal receives downlinks from multiple satellite constellations through geomagnetic ionospheric plasma (causing Faraday rotation) and changing satellite roll attitudes. Linear polarization (LP) suffers 20–30 dB polarization mismatch fading (blackouts). Dynamic LP/LHCP/RHCP switching with AR < 3 dB enables universal multi-satellite ground reception."),
            ("WHERE", "Your Workspace: Phase-II/03_Fathima_Fitha/ | Starter Model: models/03_cp_asymmetric_gate.cst (patch zone X in [-0.35,+0.35], Y in [-0.25,+0.25], Z=0.10 mm on Quartz) | Tools & Kubo Tables: materials_and_tools/ | Papers: papers/ | Upload ALL results to: Phase-II/03_Fathima_Fitha/results/."),
            ("WHEN", "Mid-Sprint Check (Dec 21, 2026): segmented patch geometry + initial TM10/TM01 split. Stage 1 HARD DEADLINE (Dec 28, 2026): verified LP/LHCP/RHCP switching (AR < 3 dB) + all CSV/PNGs uploaded to results/. Stage 2B merge: Dec 30, 2026."),
            ("HOW", "Partition the graphene patch (e.g., orthogonal X/Y segments, diagonal slots, or asymmetric corner-gated wings separated by >= 5–20 um capacitive isolation gaps) and assign independent Kubo surface impedances Zs(mu_cx) and Zs(mu_cy) from scripts/kubo_graphene.py to split degenerate TM10 and TM01 modes with equal amplitude and +/-90 deg phase difference."),
        ],
        "in_scope": [
            "Modify ONLY the graphene patch geometry (component1:patch) into independently biasable graphene sub-regions/quadrants or orthogonal perturbation arms (keeping overall footprint compatible with ~0.5–0.7 mm patch zone).",
            "Maintain realistic microfabrication isolation gaps (minimum gap >= 5–10 um between independently gated graphene regions).",
            "Sweep asymmetric chemical potential pairs (mu_cx, mu_cy) in [0.0, 1.0] eV using exact Zs(f, mu_c) values from scripts/kubo_graphene.py.",
            "Demonstrate at least 3 distinct polarization states: State A (LP: mu_cx = mu_cy), State B (LHCP: mu_cx > mu_cy), and State C (RHCP: mu_cx < mu_cy) with mirrored symmetry.",
            "Verify AR < 3.0 dB, S11 < -10 dB, and cross-polarization isolation (>15 dB) in the 244–280 GHz window.",
        ],
        "out_of_scope": [
            "Do NOT use PIN diodes, varactor diodes, or mechanical corner switches — all LP/LHCP/RHCP switching MUST be purely electrostatic via Kubo conductivity asymmetry.",
            "Do NOT modify the off-chip Quartz substrate (3.0x3.0x0.10 mm), CPW feed line / port at Y = -1.5 mm, or design DGS/AMC layers (Fidhil's track).",
            "Do NOT add parasitic side steering strips (Gautham G's track) or polysilicon DC choke lines yet (Gautham P's track) — just leave clean DC-isolated gaps between your gated graphene zones.",
            "Do NOT allow any part of the segmented patch to touch cpw_gnd_left or cpw_gnd_right (keep >= 100 um clearance).",
        ],
        "steps": [
            "Open your pre-cloned starter Phase-II/03_Fathima_Fitha/models/03_cp_asymmetric_gate.cst and verify baseline LP resonance.",
            "Review materials_and_tools/kubo_graphene_260ghz.csv and kubo_cst_tables/*.txt (or run python materials_and_tools/kubo_graphene.py --freq-ghz 260) for exact Zs(mu_c) values from 0.0 to 1.0 eV.",
            "Create separate graphene materials/regions (e.g., Graphene_GateX and Graphene_GateY, or corner-perturbation pads) separated by a clean 10–20 um gap (note: CST tetrahedral local mesh refinement must be applied to the gap edges!).",
            "Tune patch aspect ratio (~square near 0.48 x 0.48 to 0.55 x 0.55 mm) + diagonal slot / asymmetric feed offset / corner perturbation so equal bias (mu_cx = mu_cy) gives LP (AR > 15 dB) and asymmetric bias excites orthogonal TM10 + TM01 modes in quadrature.",
            "Optimize (mu_cx, mu_cy) pair for LHCP (AR < 3 dB at target f_0 in 244–280 GHz) and swap to (mu_cy, mu_cx) to confirm mirrored RHCP (AR < 3 dB).",
            "Verify farfield LHCP vs. RHCP components (E_LHCP vs. E_RHCP) and animated/phase-swept surface currents showing 90 deg rotation across 0, 90, 180, 270 deg phase.",
        ],
        "required_results": [
            ["Bias-to-Polarization Truth Table", "Phase-II/03_Fathima_Fitha/results/M3_cp_truth_table.csv", "Exact (mu_cx, mu_cy, Vgx, Vgy) -> Polarization Mode, f_r, S11, min AR, 3-dB AR BW"],
            ["Axial Ratio vs. Frequency Curves", "Phase-II/03_Fathima_Fitha/results/M3_axial_ratio_vs_freq.csv & .png", "AR < 3.0 dB for both LHCP and RHCP states in 244–280 GHz; AR > 15 dB for LP state"],
            ["S11 Matching Across All 3 States", "Phase-II/03_Fathima_Fitha/results/M3_cp_s11_states.csv & .png", "S11 < -10 dB overlapping the AR < 3 dB bandwidth for LP, LHCP, and RHCP"],
            ["LHCP & RHCP Polar Farfield Cuts", "Phase-II/03_Fathima_Fitha/results/M3_lhcp_rhcp_polar_*.png", "Co-pol vs Cross-pol separation >= 15 dB at boresight / main beam"],
            ["Surface Current Phase Sequence", "Phase-II/03_Fathima_Fitha/results/M3_surface_current_90deg.png", "Surface current plots at phase = 0 deg and 90 deg proving circular rotation"],
        ],
        "agent_prompt": """You are the Circular Polarization & Asymmetric Gating Agent for Project Artemis (Phase 2), working for Fathima Fitha.
WORKSPACE: c:\\Users\\Aswin\\Local Drive\\artemis\\Phase-II\\03_Fathima_Fitha
GOAL: Redesign ONLY the graphene patch in models/03_cp_asymmetric_gate.cst into independently gated asymmetric graphene regions (mu_cx, mu_cy) so the antenna dynamically switches between LP, LHCP, and RHCP with Axial Ratio < 3 dB and S11 < -10 dB in 244–280 GHz. Save all outputs in results/.

NON-NEGOTIABLE CONSTRAINTS (NEVER VIOLATE):
1. Work ONLY inside Phase-II/03_Fathima_Fitha/models/. Never edit ../../prototypes/basepaper.cst.
2. Frequency band is STRICTLY 244–280 GHz (sweep 220–290 GHz), units mm/GHz, HF Frequency Domain Solver (Tetrahedral, 50 Ohm port, 2 modes).
3. NO PIN diodes, varactors, or mechanical switches. Switching MUST be purely via Kubo conductivity asymmetry (mu_cx != mu_cy) from materials_and_tools/kubo_graphene.py & kubo_cst_tables/.
4. Keep >= 5–10 um DC isolation gap between separately gated graphene regions and >= 100 um clearance to CPW ground planes.
5. Do NOT change off-chip Quartz substrate (3.0x3.0x0.10 mm, eps_r=3.78, tanD=0.0004), do NOT design DGS/AMC backing (Fidhil's track), and do NOT add parasitic side beam-steering strips (Gautham G's track).
6. Save ALL 3 states (LP, LHCP, RHCP) results into results/: AR vs. freq, S11 vs. freq, LHCP/RHCP co-pol vs cross-pol gain, and 0/90 deg current rotation plots.""",
    },
    {
        "folder": "04_Gautham_G_Kumar",
        "filename": "04_Gautham_G_Kumar_Work_Assignment.docx",
        "id": "M4",
        "name": "Gautham G Kumar",
        "role": "Beam-Steering & Parasitic Graphene Array Lead (Objective 2)",
        "track": "Electronic Beam Steering (+/- 35 deg) via Parasitic Graphene Strips (Milestone 3)",
        "cst_files": "Phase-II/04_Gautham_G_Kumar/models/04_beam_steering.cst",
        "5w1h": [
            ("WHO", "Gautham G Kumar. Works in parallel on the cloned baseline and hands off the verified lateral parasitic strip geometry (lengths, widths, lateral spacing d_para, and mu_c switching states) to Aswin (Lead) for Stage 2C integration."),
            ("WHAT", "Design two (or symmetric arrays of) sub-wavelength parasitic graphene strips flanking the main radiating patch along +/-X, gated between mu_c = 0.0 eV (transparent/director state) and mu_c = 1.0 eV (plasmonic reflector state) to steer the main radiation beam electronically by +/-30 to +/-40 deg (target +/-35 deg)."),
            ("WHY", "Ground stations and ESIM terminals must continuously track overhead LEO satellites moving at ~7.5 km/s (~90 min orbit) across the sky. Mechanical tracking gimbals are bulky, slow, and expensive, while >200 GHz semiconductor phase shifters suffer >6 dB insertion loss. Parasitic graphene director/reflector modulation lets the ground-station unit element steer +/-35 deg electronically with zero phase shifters."),
            ("WHERE", "Your Workspace: Phase-II/04_Gautham_G_Kumar/ | Starter Model: models/04_beam_steering.cst (lateral zone |X| in [0.35,1.35], Y in [-0.30,+0.40], Z=0.10 mm on Quartz, clear of CPW ground at Y<=-0.34) | Tools & Kubo Tables: materials_and_tools/ | Papers: papers/ | Upload ALL results to: Phase-II/04_Gautham_G_Kumar/results/."),
            ("WHEN", "Mid-Sprint Check (Dec 21, 2026): initial parasitic strip spacing sweep & beam tilt check. Stage 1 HARD DEADLINE (Dec 28, 2026): symmetric -35/0/+35 deg steering + all CSV/PNGs uploaded to results/. Stage 2C merge: Dec 31, 2026."),
            ("HOW", "Add parasitic graphene strips (single strips or segmented sub-wavelength resonators) at distance d_para from the driven patch edges in 04_beam_steering.cst, apply Kubo surface impedances from scripts/kubo_graphene.py for (mu_L, mu_R) in {(0,0), (1.0,0.0), (0.0,1.0), (1.0,1.0)} eV, and analyze E-plane/H-plane farfield angle shifts."),
        ],
        "in_scope": [
            "Design and position parasitic graphene director/reflector strips laterally adjacent to the driven patch (keeping Y > -0.25 mm or sufficient gap from CPW ground planes at Y <= -0.34 mm).",
            "Optimize strip width (W_para), strip length (L_para ~ 0.45–0.60 mm), lateral gap (d_para), and strip segmentation if needed for strong Yagi-Uda mutual coupling.",
            "Evaluate all 4 switching combinations of (mu_Left, mu_Right): (0.0, 0.0) broadside, (1.0, 0.0) steer right (+theta), (0.0, 1.0) steer left (-theta), and (1.0, 1.0) beamwidth narrowing.",
            "Verify main-lobe steering range >= +/-30 deg (target +/-35 deg) with preserved S11 < -10 dB and minimal gain drop (< 1.5 dB scan loss).",
        ],
        "out_of_scope": [
            "Do NOT use phase-shifter ICs, PIN diodes, or multiple RF feed ports — keep strictly single-port excitation (Port 1 at Y = -1.5 mm).",
            "Do NOT modify the driven patch's internal CP cuts (Fathima's track), substrate thickness, or add DGS/AMC layers (Fidhil's track).",
            "Do NOT place parasitic strips overlapping the CPW ground planes (Y <= -L_sub/2 + L_gnd) — maintain >= 80–100 um Y-clearance from CPW ground.",
            "Do NOT invent non-Kubo conductivity values; strictly use scripts/kubo_graphene.py values for mu_c = 0.0 eV and 1.0 eV (and intermediate check at 0.5 eV).",
        ],
        "steps": [
            "Open your pre-cloned starter Phase-II/04_Gautham_G_Kumar/models/04_beam_steering.cst.",
            "Parameterize lateral parasitic strips (L_para, W_para, d_para, Y_offset_para) flanking component1:patch along -X and +X on Z = h_sub.",
            "Create two independent graphene materials: Graphene_Para_Left(mu_L) and Graphene_Para_Right(mu_R) using Kubo conductivity/impedance from scripts/kubo_graphene.py.",
            "Sweep d_para (typically 0.05 to 0.25 mm ~ lambda_g/4 to lambda_0/4) and L_para (0.40 to 0.65 mm) to maximize forward/backward scattering asymmetry between mu_c = 0.0 eV and 1.0 eV.",
            "Simulate all 4 bias combinations across 220–290 GHz and extract farfield polar cuts (phi = 0 deg, phi = 90 deg) at peak resonant frequencies (246.5, 260, 268.5 GHz).",
            "Verify symmetric left/right beam tilt (target -35 deg / 0 deg / +35 deg), S11 < -10 dB in all states, and SLL < -10 dB.",
        ],
        "required_results": [
            ["Beam-Steering Switching Table", "Phase-II/04_Gautham_G_Kumar/results/M4_steering_states.csv", "(mu_L, mu_R) -> Main Lobe Direction (theta, phi), Peak Gain, 3-dB Beamwidth, SLL, S11"],
            ["Overlaid Polar Steering Cuts", "Phase-II/04_Gautham_G_Kumar/results/M4_steering_polar_overlay.png", "Single polar/Cartesian pattern plot overlaying Left (-30..-40 deg), Broadside (0 deg), Right (+30..+40 deg)"],
            ["S11 Across Steering States", "Phase-II/04_Gautham_G_Kumar/results/M4_steering_s11.csv & .png", "S11 < -10 dB maintained across all steering states in 244–280 GHz"],
            ["3D Farfield Lobes (Left & Right)", "Phase-II/04_Gautham_G_Kumar/results/M4_3d_steer_left.png & M4_3d_steer_right.png", "Visual proof of asymmetric reflector/director beam deflection"],
            ["Parasitic Induced Surface Currents", "Phase-II/04_Gautham_G_Kumar/results/M4_surface_current_steer.png", "Shows strong current on active reflector strip (1.0 eV) vs low current on transparent strip (0.0 eV)"],
        ],
        "agent_prompt": """You are the Parasitic Graphene Beam-Steering Agent for Project Artemis (Phase 2), working for Gautham G Kumar.
WORKSPACE: c:\\Users\\Aswin\\Local Drive\\artemis\\Phase-II\\04_Gautham_G_Kumar
GOAL: Add lateral parasitic graphene strips beside the driven patch in models/04_beam_steering.cst and tune their spacing/dimensions so switching (mu_L, mu_R) between 0.0 eV and 1.0 eV electronically steers the main lobe by +/-30 to +/-40 deg (target +/-35 deg) with S11 < -10 dB. Save all outputs in results/.

NON-NEGOTIABLE CONSTRAINTS (NEVER VIOLATE):
1. Work ONLY inside Phase-II/04_Gautham_G_Kumar/models/. Never edit ../../prototypes/basepaper.cst.
2. Frequency band is STRICTLY 244–280 GHz (sweep 220–290 GHz), units mm/GHz, single Waveguide Port 1 at Y = -1.5 mm (50 Ohm, 2 modes).
3. NO active phase shifters, multi-port beamformers, or PIN diodes — steering MUST be passive Yagi-Uda parasitic coupling modulated by Kubo mu_c in [0.0, 1.0] eV from materials_and_tools/kubo_cst_tables/.
4. Keep parasitic strips strictly clear of cpw_gnd_left and cpw_gnd_right (>= 90 um Y-clearance) and clear of the driven patch (>= 40 um X-gap).
5. Do NOT change the off-chip Quartz substrate (3.0x3.0x0.10 mm, eps_r=3.78, tanD=0.0004), do NOT cut the driven patch for CP (Fathima's track), and do NOT build DGS/AMC layers (Fidhil's track).
6. Save ALL outputs into results/: overlaid Left/Center/Right polar beam plots, S11 across all 4 states, SLL, scan loss, and surface current verification.""",
    },
    {
        "folder": "05_Gautham_P_Sankar",
        "filename": "05_Gautham_P_Sankar_Work_Assignment.docx",
        "id": "M5",
        "name": "Gautham P Sankar",
        "role": "CMOS Bias Network & Ground-Rx Link-Budget Validation Lead (Objective 4)",
        "track": "20 nm ALD HfO2 Gate Stack, High-R Polysilicon RF Chokes & Ground-Station Link Margin (Milestone 4)",
        "cst_files": "Phase-II/05_Gautham_P_Sankar/models/04b_bias_network_test.cst",
        "5w1h": [
            ("WHO", "Gautham P Sankar. Works in parallel to design & validate the electrostatic DC biasing network and Ground-Station-to-LEO sub-THz link budget; hands off verified HfO2 layer + polysilicon bias line geometry to Aswin (Lead) for Stage 2D final integration, and integrates final Phase 2 gain/efficiency/AR numbers into the Ground-Rx link budget."),
            ("WHAT", "(1) Model a realistic CMOS-compatible electrostatic bias network using a 20 nm ALD HfO2 gate oxide (eps_r = 25, breakdown safe at < 3.3 V) and high-resistivity polysilicon bias lines (R_sheet > 50 kOhm/sq) acting as RF chokes; (2) Prove negligible RF perturbation on S11, Gain, and Pattern; (3) Build a Python Ground-Station Receiver (Rx) LEO downlink budget analyzer (modeling T_sys, tropospheric H2O/rain fade, Faraday margin, single-element >10.5 dBi vs 4x4/8x8 array scaling) across 244–280 GHz."),
            ("WHY", "The base paper assumed idealized bulk conductivity without physical DC bias pads or routing, and 300 nm SiO2 requires >35–50 V (incompatible with 3.3 V CMOS controllers). Worse, metallic bias lines radiate parasitically at 260 GHz unless replaced by high-sheet-resistance polysilicon RF chokes. Per faculty guide direction focusing on the Ground Station antenna, we must prove Ground-Rx link closure over 600 km LEO FSPL (>156.3 dB) factoring ground noise temperature T_sys and tropospheric fade (without relying on space-only qualification claims)."),
            ("WHERE", "Your Workspace: Phase-II/05_Gautham_P_Sankar/ | Starter Model: models/04b_bias_network_test.cst | Tools & Kubo Tables: materials_and_tools/ | Papers: papers/ | Upload ALL results & leo_link_budget.py outputs to: Phase-II/05_Gautham_P_Sankar/results/."),
            ("WHEN", "Mid-Sprint Check (Dec 21, 2026): HfO2 Vg-to-mu_c curves + initial Ground-Rx link budget script. Stage 1 HARD DEADLINE (Dec 28, 2026): bias RF-isolation proof (<0.3 dB loss) + link budget CSVs uploaded to results/. Stage 2D final integration: Jan 2–4, 2027."),
            ("HOW", "Add a thin 20 nm HfO2 gate dielectric layer (modeled efficiently via thin-sheet / equivalent capacitance or refined local mesh so Tet solver stays fast) + high-resistivity polysilicon micro-lines (width ~ 5–15 um, R_sheet >= 50 kOhm/sq -> sigma_poly = 1/(R_sheet * t_poly)) routed to edge DC pads in 04b_bias_network_test.cst. Then build results/leo_link_budget.py treating the Phase 2 antenna as the Ground Station Rx element (and N x N ground array)."),
        ],
        "in_scope": [
            "Verify and extend the electrostatic gate-voltage model in materials_and_tools/kubo_graphene.py (20 nm HfO2, eps_r = 25, quantum capacitance series model) confirming Vg <= 3.3 V covers working mu_c states (0.0 to ~0.51 eV) with static leakage power < 1 uW.",
            "Design high-resistivity polysilicon RF-choke bias traces (R_sheet >= 50 kOhm/sq) + corner/edge DC bond pads on 04b_bias_network_test.cst, ensuring minimal RF current leakage along bias lines.",
            "Solve CST thin-layer meshing safely: compare exact 20 nm HfO2 vs. equivalent thin dielectric / effective stack capacitance so simulation memory/runtime stays practical.",
            "Write results/leo_link_budget.py modeling LEO-to-Ground Station Downlink (244–280 GHz, 500–1200 km slant range, nominal 600 km FSPL >156.3 dB): include Ground Rx system noise temperature (T_sys), tropospheric clear-sky + rain/water-vapor fade, Faraday polarization loss factor (LP vs. Phase 2 CP AR < 3 dB), and BOTH single-element (>10.5 dBi) AND 4x4 / 8x8 ground-station array scaling for multi-Gbps closure.",
        ],
        "out_of_scope": [
            "Do NOT replace high-R polysilicon RF chokes with standard copper/gold DC bias lines without inductive spiral/radial stub chokes — copper lines without chokes destroy the 260 GHz radiation pattern.",
            "Do NOT modify the core off-chip Quartz substrate (3.0x3.0x0.10 mm, eps_r=3.78, tanD=0.0004), CPW port dimensions, or redesign Fidhil's AMC / Fathima's CP cuts / Gautham G's parasitic strips.",
            "Do NOT frame the Phase 2 verification around space-borne satellite qualification (atomic oxygen, LEO vacuum outgassing) — keep focus strictly on Ground Station / ESIM receiver performance and realistic satellite Tx EIRP assumptions.",
        ],
        "steps": [
            "Run python materials_and_tools/kubo_graphene.py and verify Vg vs. mu_c for 20 nm HfO2 (eps_r = 25) vs. Phase 1 300 nm SiO2 (eps_r = 3.9); export comparison curve to results/M5_vg_comparison.png.",
            "Open your pre-cloned starter Phase-II/05_Gautham_P_Sankar/models/04b_bias_network_test.cst.",
            "Add high-R polysilicon material (e.g., t_poly = 0.2 um, sigma = 1/(50e3 * 0.2e-6) = 100 S/m) and route 10 um wide bias traces from the patch/parasitic zones to edge DC pads (e.g., at X = +/-1.4 mm, Y = +1.4 mm), plus thin HfO2 gate dielectric / bottom gate electrode test.",
            "Run S11 and Farfield comparison between 'No Bias Network' vs. 'With HfO2 + Polysilicon Bias Network' and confirm resonance shift < 2% and gain degradation < 0.3 dB.",
            "Develop results/leo_link_budget.py with our Phase 2 antenna as the Ground Station Rx (single element >10.5 dBi AND 4x4/8x8 ground array), comparing Phase 1 LP vs. Phase 2 CP + +/-35 deg tracking across 500–1200 km LEO orbits.",
        ],
        "required_results": [
            ["HfO2 Gate Voltage & Power Curve", "Phase-II/05_Gautham_P_Sankar/results/M5_vg_vs_muc.csv & .png", "Proves Vg <= 3.3 V achieves mu_c >= 0.5 eV (vs >35 V for SiO2); static power < 1 uW"],
            ["RF Isolation / Perturbation Proof", "Phase-II/05_Gautham_P_Sankar/results/M5_bias_rf_comparison.csv & .png", "Overlay of S11 & Gain (Without vs. With Bias Lines): delta f_r < 2%, delta Gain < 0.3 dB"],
            ["Bias Line Current Suppression", "Phase-II/05_Gautham_P_Sankar/results/M5_bias_surface_current.png", "Surface current visual confirming RF chokes block 260 GHz leakage to DC pads"],
            ["Ground-Rx LEO Link-Budget Script & CSV", "Phase-II/05_Gautham_P_Sankar/results/leo_link_budget.py & M5_link_budget_analysis.csv", "Ground Station Rx link margin at 600 km (FSPL > 156.3 dB), including T_sys, rain/H2O fade, single-element vs 4x4/8x8 array scaling, and LP vs CP"],
        ],
        "agent_prompt": """You are the CMOS Bias Network & Ground-Station Link-Budget Agent for Project Artemis (Phase 2), working for Gautham P Sankar.
WORKSPACE: c:\\Users\\Aswin\\Local Drive\\artemis\\Phase-II\\05_Gautham_P_Sankar
GOAL: (1) Design and verify a CMOS-compatible <3.3 V electrostatic bias network (20 nm ALD HfO2, eps_r=25 + high-resistivity polysilicon RF-choke lines R_sheet >= 50 kOhm/sq) in models/04b_bias_network_test.cst with negligible RF degradation (<0.3 dB gain loss, <2% freq shift); (2) Build results/leo_link_budget.py with our Phase 2 antenna acting as the Ground Station Receiver (Rx) for 244–280 GHz LEO downlinks (including single-element >10.5 dBi and 4x4/8x8 array scaling). Save all outputs in results/.

NON-NEGOTIABLE CONSTRAINTS (NEVER VIOLATE):
1. Work ONLY inside Phase-II/05_Gautham_P_Sankar/models/. Never edit ../../prototypes/basepaper.cst.
2. Frequency band is STRICTLY 244–280 GHz (sweep 220–290 GHz), units mm/GHz, HF Frequency Domain Solver.
3. Bias traces MUST use high-resistivity polysilicon (R_sheet >= 50 kOhm/sq) or proven RF chokes — NEVER unchoked copper/gold DC wires connected to the radiating patch.
4. Keep DC pads away from the CPW Waveguide Port 1 (Y = -1.5 mm) and maintain >= 100 um clearance between patch and CPW ground.
5. Link budget MUST model Ground Station Rx (T_sys, tropospheric H2O/rain fade, 500–1200 km LEO slant path, Faraday polarization loss, single-element vs array scaling) matching materials_and_tools/Project_Phase_1_Detailed_Report.md Section 2 & 5.""",
    },
]


def build_common_lock_section(doc: Document) -> None:
    add_h1(doc, "1. Non-Negotiable Project Guardrails (Anti-Drift Constraints for AI Agents)")
    add_callout(
        doc,
        "CRITICAL: READ BEFORE USING ANY AI CODING OR SIMULATION AGENT",
        GLOBAL_CONSTRAINTS,
        kind="warn",
    )
    add_h2(doc, "Locked Baseline Architecture & CST Coordinate Contract")
    add_styled_table(
        doc,
        ["Parameter / Layer", "Locked Specification (Phase 2 Common Interface)"],
        BASELINE_TABLE_ROWS,
        col_widths=[2.1, 4.9],
    )


def build_member_section(doc: Document, m: dict[str, Any], standalone: bool = True) -> None:
    if standalone:
        add_banner(
            doc,
            f"PROJECT ARTEMIS — PHASE 2 WORK ASSIGNMENT ({m['id']})",
            f"Assigned To: {m['name']}  |  {m['role']}",
            [
                ("Project Title", "Multi-Reconfigurable Off-Chip Graphene Antenna with Metasurface Backing for 6G & Sub-THz LEO Ground Stations"),
                ("Assigned Member", f"{m['name']} ({m['role']})"),
                ("Owned Track", m["track"]),
                ("Sprint Deadlines", "Mid-Sprint Check: Dec 21, 2026 | Stage 1 Due: Dec 28, 2026 | Final Sign-Off: Jan 4, 2027"),
                ("Target Band & Platform", "244–280 GHz (Sweep 220–290 GHz) | CST Studio Suite 2021 + Python Automation"),
                ("Primary CST Deliverable(s)", m["cst_files"]),
                ("Workspace Root", r"c:\Users\Aswin\Local Drive\artemis"),
            ],
        )
        build_common_lock_section(doc)
        section_offset = 1
    else:
        add_h1(doc, f"Member Assignment {m['id']}: {m['name']} — {m['role']}")
        section_offset = 0

    sec_num = (lambda n: f"{n + section_offset}.") if standalone else (lambda n: f"{m['id']}.{n}")

    add_h1(doc, f"{sec_num(1)} Complete 5W + 1H Assignment Breakdown")
    add_styled_table(
        doc,
        ["Dimension", "Detailed Assignment Specification"],
        [[w, desc] for w, desc in m["5w1h"]],
        col_widths=[1.2, 5.8],
    )

    add_h1(doc, f"{sec_num(2)} Scope Boundaries (Preventing Cross-Track Collisions)")
    add_callout(doc, "IN SCOPE — What You Own and May Modify", m["in_scope"], kind="info")
    add_callout(doc, "OUT OF SCOPE — Strict Prohibitions (Do Not Alter)", m["out_of_scope"], kind="warn")

    add_h1(doc, f"{sec_num(3)} Step-by-Step Execution Procedure")
    add_bullets(doc, m["steps"])

    add_h1(doc, f"{sec_num(4)} Required Results & Quantitative Acceptance Criteria")
    add_callout(
        doc,
        "MANDATORY DELIVERABLE CHECKLIST (Must Pass Before Stage 2 Handoff)",
        [
            f"Upload ALL exported CSVs, labeled PNG plots, and final results into Phase-II/{m['folder']}/results/.",
            "Every CST model MUST retain clean history tree parameters and converge with Delta S < 0.01.",
        ],
        kind="success",
    )
    add_styled_table(
        doc,
        ["Required Output", "Target File Path(s)", "Quantitative Pass / Fail Acceptance Criteria"],
        m["required_results"],
        col_widths=[1.9, 2.2, 2.9],
    )

    add_h1(doc, f"{sec_num(5)} Copy-Paste Prompt for Your External AI Agent")
    add_code_block(
        doc,
        f"System / Task Prompt for {m['name']}'s Agent (Copy & Paste Verbatim)",
        m["agent_prompt"],
    )


def generate_individual_docs() -> list[Path]:
    created: list[Path] = []
    for m in MEMBERS:
        doc = Document()
        configure_document(doc, f"{m['id']} — {m['name']}")
        build_member_section(doc, m, standalone=True)
        member_dir = OUT_DIR / m["folder"]
        member_dir.mkdir(parents=True, exist_ok=True)
        out_path = member_dir / m["filename"]
        doc.save(str(out_path))
        created.append(out_path)
    return created


def generate_master_doc() -> Path:
    doc = Document()
    configure_document(doc, "Master Work Assignment (All 5 Members)")
    add_banner(
        doc,
        "PROJECT ARTEMIS — PHASE 2 MASTER WORK ASSIGNMENT",
        "Controlled Engineering Specification, Anti-Drift Guardrails, 5W+1H & Required Deliverables (5 Members)",
        [
            ("Project Title", "Multi-Reconfigurable Off-Chip Graphene Antenna with Metasurface Backing for 6G & Sub-THz LEO Ground Stations"),
            ("Team (5 Members)", "Aswin V A (Lead), Fidhil Ashraf, Fathima Fitha, Gautham G Kumar, Gautham P Sankar"),
            ("Application Focus", "Ground Station / ESIM Terminal Antenna Element (Option 1: Single-Element CST Core + Ground-Rx Array Link Budget)"),
            ("Sprint Deadlines", "Mid-Sprint: Dec 21, 2026 | Stage 1 Hard Deadline: Dec 28, 2026 | Final Sign-Off: Jan 4, 2027"),
            ("Target Spectrum", "244–280 GHz Sub-THz Atmospheric Window (CST Sweep: 220–290 GHz)"),
            ("Faculty Guide & Institution", "Mr. Premkumar C. V. | Division of ECE, SOE, CUSAT"),
            ("Phase 1 Baseline Source", "prototypes/basepaper.cst & Results/Project_Phase_1_Detailed_Report.md (DO NOT MODIFY)"),
            ("Phase 2 Workspace", "Phase-II/01_Aswin_VA..05_Gautham_P_Sankar/ (each with models/, materials_and_tools/, papers/, results/)"),
        ],
    )

    build_common_lock_section(doc)

    add_h1(doc, "2. Master 5-Member Ownership & Handoff Matrix")
    overview_rows = [
        [
            f"{m['name']}\n({m['id']})",
            m["role"],
            m["cst_files"],
            " | ".join(r[2] for r in m["required_results"][:2]),
        ]
        for m in MEMBERS
    ]
    add_styled_table(
        doc,
        ["Member", "Owned Track", "CST / Code Deliverables", "Primary Acceptance KPIs"],
        overview_rows,
        col_widths=[1.25, 1.55, 2.0, 2.2],
    )

    add_h1(doc, "3. Master Integration Schedule & Synchronization Gates")
    add_styled_table(
        doc,
        ["Stage", "Owners", "Activity", "Gate Criteria"],
        MASTER_SCHEDULE_ROWS,
        col_widths=[1.2, 1.5, 2.5, 1.8],
    )

    for m in MEMBERS:
        doc.add_page_break()
        build_member_section(doc, m, standalone=False)

    out_path = OUT_DIR / "Phase2_Master_Work_Assignment_All_Members.docx"
    doc.save(str(out_path))
    return out_path


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    master = generate_master_doc()
    individuals = generate_individual_docs()
    print(f"Generated master doc: {master}")
    for p in individuals:
        print(f"Generated member doc: {p}")


if __name__ == "__main__":
    main()
