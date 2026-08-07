# RTL-to-GDS: 4-bit Arithmetic Calculator

A compact end-to-end RTL-to-GDS demonstrator implementing a 4-bit Arithmetic Calculator using synthesizable Verilog and an open-source RTL→GDS flow (Yosys + OpenROAD + OpenSTA) with the Nangate45 standard cell library. The project shows how to go from RTL through synthesis, placement & routing, STA, and generate layout artifacts (DEF / GDS) when the required technology files are available.

---

## Table of contents

- [Project overview](#project-overview)
- [Features](#features)
- [Design summary / interfaces](#design-summary--interfaces)
- [Repository structure](#repository-structure)
- [Quick start — reproduce the flow](#quick-start--reproduce-the-flow)
- [Tools used](#tools-used)
- [Folder descriptions & where to put technology files](#folder-descriptions--where-to-put-technology-files)
- [Cell counts & gate statistics (synthesis)](#cell-counts--gate-statistics-synthesis)
- [Static timing analysis (OpenSTA) — summary](#static-timing-analysis-opensta--summary)
- [Outputs & screenshots](#outputs--screenshots-images)
- [Known limitations](#known-limitations)
- [Future improvements](#future-improvements)
- [References](#references)

---

## Project overview

This repository contains:
- Synthesizable Verilog RTL for a 4-bit arithmetic calculator (`rtl/`)
- Testbenches and simulation assets (`tb/`)
- Scripts to run synthesis, P&R, and STA (`scripts/`)
- Constraint and technology placeholder directories for LEF/.lib/SDC (`constraints/`, `libs/`, `pdk/`)
- Report aggregation (`reports/`, `final_reports/`) and images/screenshots (`images/`)

The flow is intended for learning and demonstration; it is not a production IP release.

---

## Features

- 4-bit arithmetic calculator RTL (add/subtract, multiply, divide, and flags)
- Testbenches for functional verification
- Synthesis and P&R scripts (Yosys / OpenROAD) and STA examples (OpenSTA)
- Directory layout to collect reports, constraints, and tech files
- Nangate45 standard cell library based flow
- Guidance to reproduce the flow locally or inside a container

---

## Design summary / interfaces

Top-level signals (typical; see `rtl/` top-level module header for exact ports):

**Inputs**
- `A[3:0]` — operand A
- `B[3:0]` — operand B
- `opcode[?]` — operation select (see `rtl/` top module comments)
- `clk` (optional) — clock (if design uses registers)
- `rst_n` (optional) — active-low reset

**Outputs**
- `Y[3:0]` — result
- `carry_out` / `borrow_out` — arithmetic flags
- optional status flags: `zero`, `overflow`, `negative`

Check the top-level module in `rtl/` for exact pin names and opcode encodings.

---

## Repository structure

```RTL-to-GDS-Calculator/
├── constraints/          # SDC/floorplan/other timing & P&R constraint files
├── docs/                 # Design notes, HOWTOs
├── final_reports/        # Consolidated sign-off reports and PDFs
├── images/               # Screenshots (layout, waveforms, diagrams)
│   └── Timing_Report/    # Setup/hold timing report screenshots
├── libs/                 # Technology: LEF / .lib / .tcl wrappers (place here)
├── pdk/                  # PDK-specific wrappers or local tech assets
├── reports/              # Generated intermediate reports (synthesis, pnr, sta)
├── rtl/                  # Verilog RTL (top-level + modules)
├── scripts/              # Synthesis, P&R, and STA runner scripts
├── tb/                   # Testbenches and test vectors
├── .gitignore
├── .history_sta
├── LICENSE
├── Readme.md
├── generic.dot
└── generic.png
```

---

## Quick start — reproduce the flow

> Important: open each script in `scripts/` and edit paths (`libs/`, `pdk/`, `results/`), and confirm the top module name before running.

**1. Clone the repository**
```bash
git clone https://github.com/pushpendra-1997/RTL-to-GDS-Calculator.git
cd RTL-to-GDS-Calculator
```

**2. Supply technology files**
- Place LEF and Liberty (`.lib`) files and any PDK assets under `libs/` or `pdk/` as required by your scripts.
- Put SDC/floorplan anchors in `constraints/` if you have custom constraints.

**3. Functional verification (Vivado recommended)**
- Create a Vivado project, add `rtl/` and `tb/` sources, run behavioral simulation and verify test vectors.
- Or use a CLI simulator, e.g. Icarus Verilog:
```bash
iverilog -o simv rtl/*.v tb/*.v
vvp simv
```

**4. Synthesis (Yosys)**

Run the Yosys script in `scripts/synth/` (or the equivalent script). Example pattern:
```bash
yosys -p "read_verilog rtl/*.v; synth -top <top_module> -liberty libs/<tech>.lib; write_verilog results/netlist/<top>_gate.v; write_json reports/synthesis/<top>.json"
```

**5. Place & Route (OpenROAD)**

Run OpenROAD with the TCL flow in `scripts/pnr/` (update LEF/LIB paths first):
```bash
openroad scripts/pnr/top_flow.tcl
```

**6. Static Timing Analysis (OpenSTA)**

Run the STA script (adjust paths to generated netlist, SDC, and liberty):
```bash
opensta -f scripts/sta/top_sta.tcl
```

**7. Inspect artifacts**
- Check `reports/`, `final_reports/`, `results/` (if created by scripts), and `images/` for logs, STA outputs, and screenshots.

### Scripts & where to edit paths

| Script directory | What to edit |
|---|---|
| `scripts/synth/` | Liberty (`.lib`) path, top module name, output directories |
| `scripts/pnr/` | LEF, synthesized netlist, floorplan/IO constraint paths, output directories |
| `scripts/sta/` | SDC path, mapped netlist/SPEF paths, liberty file path for timing |

Every script contains a header describing expected inputs — edit those headers to match your local environment.

---

## Tools used

| Tool | Purpose |
|---|---|
| Xilinx Vivado | RTL design and functional verification |
| Yosys | Logic synthesis |
| OpenROAD | Placement, clock-tree synthesis, and routing |
| OpenSTA | Static timing analysis |
| Nangate45 Library | Standard cell library |

---

## Folder descriptions & where to put technology files

| Folder | Description |
|---|---|
| `constraints/` | SDC and floorplan anchors used by OpenROAD/OpenSTA |
| `libs/` | Place LEF, `.lib` (Liberty), and other technology files here |
| `pdk/` | Optional PDK-specific wrappers or local tech assets |
| `rtl/` | Verilog RTL sources (top-level and submodules) |
| `tb/` | Testbenches and stimulus vectors for verification |
| `scripts/` | Runner scripts for synthesis, P&R, and STA |
| `reports/` | Generated logs and intermediate reports produced by the flow |
| `final_reports/` | Consolidated human-readable reports and sign-off files |
| `images/` | Screenshots of layouts, waveforms, and diagrams used in documentation |

---

## Cell counts & gate statistics (synthesis)

### Module summary

| Module | Wires | Wire bits | Public wires | Public wire bits | Cells |
|---|---|---|---|---|---|
| adder_subtractor | 6 | 18 | 6 | 18 | 5 |
| brentkong_adder | 20 | 29 | 5 | 14 | 20 |
| calculator | 85 | 124 | 17 | 48 | 79 |
| divider | 145 | 187 | 13 | 37 | 150 |
| multiplier | 84 | 124 | 11 | 34 | 89 |
| **Total (aggregated)** | **340** | **482** | **52** | **151** | **339** |

### Design hierarchy

```
calculator
├── adder_subtractor
│ └── brentkong_adder
├── divider
└── multiplier
```

### Gate-type breakdown by module

| Cell type | adder_subtractor | brentkong_adder | calculator | divider | multiplier | **Total** |
|---|---|---|---|---|---|---|
| AND2_X1 | – | 2 | 2 | 5 | 2 | **11** |
| AND4_X1 | – | – | 1 | – | – | **1** |
| AOI211_X1 | – | – | – | 1 | 1 | **2** |
| AOI21_X1 | – | 2 | 12 | 16 | 4 | **34** |
| AOI221_X1 | – | – | – | 1 | – | **1** |
| AOI22_X1 | – | – | 1 | 4 | – | **5** |
| DFFR_X1 | – | – | 12 | 26 | 22 | **60** |
| INV_X1 | – | – | 22 | 38 | 27 | **87** |
| MUX2_X1 | – | – | 4 | 17 | 16 | **37** |
| NAND2_X1 | – | 2 | 6 | 6 | 3 | **17** |
| NAND3_X1 | – | – | 1 | 2 | 2 | **5** |
| NOR2_X1 | – | 2 | 4 | 3 | 4 | **13** |
| NOR3_X1 | – | – | 1 | 2 | 2 | **5** |
| OAI211_X1 | – | – | – | 4 | – | **4** |
| OAI21_X1 | – | 2 | 1 | 10 | 4 | **17** |
| OAI221_X1 | – | – | 5 | – | – | **5** |
| OAI22_X1 | – | – | 3 | – | – | **3** |
| OR2_X1 | – | 2 | – | 4 | – | **6** |
| OR3_X1 | – | – | 1 | – | – | **1** |
| XNOR2_X1 | – | 6 | – | 7 | 2 | **15** |
| XOR2_X1 | 4 | 2 | – | 4 | – | **10** |

---

## Static timing analysis (OpenSTA) — summary

OpenSTA version (from logs): 2.0.17

**SDC warning observed:**
> `Warning: calculator.sdc, 5 set_input_delay relative to a clock defined on the same port/pin not allowed.`

Recommendation: remove or correct `set_input_delay` entries that reference pins defined as clocks; specify input delays relative to external sources or use appropriate SDC conventions.

**Selected STA excerpts (from provided log):**

**1) Recovery check (async_default)**
- Startpoint: `rst` (input port clocked by `clk`)
- Endpoint: `_132_` (recovery check against rising-edge clock `clk`)
- Data arrival time: 1.01
- Data required time: 9.95
- **Slack: 8.94 (MET)**

**2) Register path (clk)**
- Startpoint: `B[0]` (input port clocked by `clk`)
- Endpoint: `_135_` (rising edge DFF)
- Data arrival time: 1.35
- Data required time: 9.86
- **Slack: 8.51 (MET)**

**OpenSTA run summary lines in log:**
- TNS: 0.00
- WNS: 0.00

For full timing coverage, see the complete STA reports under [`reports/`](reports/) or [`final_reports/`](final_reports/).

---

## Outputs & screenshots (images/)

The repository contains example images under [`images/Timing_Report/`](images/Timing_Report/) along with layout and routing snapshots in [`images/`](images/).

### Physical design flow

<p float="left">
  <img src="images/floorplan.png" width="300" alt="Floorplan"/>
  <img src="images/Placement.png" width="300" alt="Placement"/>
  <img src="images/CTS.png" width="300" alt="Clock Tree Synthesis"/>
</p>

<p float="left">
  <img src="images/global_routing.png" width="300" alt="Global Routing"/>
  <img src="images/detailed_routing.png" width="300" alt="Detailed Routing"/>
  <img src="images/fillers.png" width="300" alt="Fillers"/>
</p>

<p float="left">
  <img src="images/power_pads.png" width="300" alt="Power Pads"/>
  <img src="images/layout.png" width="300" alt="Final Layout"/>
</p>

### Timing reports

**Setup timing**

<p float="left">
  <img src="images/Timing_Report/setup_report1.png" width="300" alt="Setup Timing Report 1"/>
  <img src="images/Timing_Report/setup_report2.png" width="300" alt="Setup Timing Report 2"/>
</p>

**Hold timing**

<p float="left">
  <img src="images/Timing_Report/hold_report1.png" width="300" alt="Hold Timing Report 1"/>
  <img src="images/Timing_Report/hold_report2.png" width="300" alt="Hold Timing Report 2"/>
</p>

**Additional reports**

<p float="left">
  <img src="images/Timing_Report/image1.png" width="300" alt="Timing Report Image 1"/>
  <img src="images/Timing_Report/image2.png" width="300" alt="Timing Report Image 2"/>
  <img src="images/Timing_Report/image3.png" width="300" alt="Timing Report Image 3"/>
  <img src="images/Timing_Report/imag4.png" width="300" alt="Timing Report Image 4"/>
</p>

Recommended screenshots to add for further documentation:
- Congestion heatmap
- STA worst-path waveform or timing diagram
- Top-level block diagram (`generic.png` / `generic.dot` visualization)

---

## Known limitations

- Requires user-supplied technology files (LEF/`.lib`/PDK assets) not included in this repo
- Demonstration/learning-oriented flow, not sign-off-qualified for production
- SDC constraints may need adjustment depending on target library (see STA warning above)

---

## Future improvements

- Extend to 8-bit/16-bit calculator
- Pipelined architecture
- Low-power optimization
- Multi-cycle operation support
- Design for Testability (DFT)
- Formal verification
- Power-aware physical implementation

---

## References

- [OpenROAD Project](https://theopenroadproject.org/)
- [Yosys Open Synthesis Suite](https://github.com/YosysHQ/yosys)
- [OpenSTA](https://github.com/The-OpenROAD-Project/OpenSTA)
- [Nangate Open Cell Library](https://si2.org/open-cell-library/)
