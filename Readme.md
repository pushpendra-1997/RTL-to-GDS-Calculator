# RTL-to-GDS Implementation of a 4-bit Arithmetic Calculator

An end-to-end ASIC implementation of a **4-bit Arithmetic Calculator** using an **open-source RTL-to-GDS design flow** with the **Nangate45 standard cell library**. This project demonstrates the complete digital ASIC implementation process, starting from RTL design in Verilog through synthesis, floorplanning, placement, clock tree synthesis, routing, timing analysis, and final GDSII generation using industry-standard open-source EDA tools. Open-source RTL-to-GDS flows commonly integrate tools such as Yosys for synthesis and OpenROAD for physical design.

---

## Project Overview

This project implements a **4-bit Arithmetic Calculator** capable of performing basic arithmetic operations on two 4-bit operands. The objective is to gain hands-on experience with the complete ASIC implementation flow and understand how RTL is transformed into a manufacturable layout.

The design flow includes:

- RTL Design (Verilog HDL)
- Logic Synthesis
- Gate-level Netlist Generation
- Floorplanning
- Standard Cell Placement
- Clock Tree Synthesis (CTS)
- Global & Detailed Routing
- Static Timing Analysis (STA)
- Power and Area Analysis
- Design Rule Checking (DRC)
- Final GDSII Generation

---

## Features

- 4-bit arithmetic calculator
- Synthesizable Verilog RTL
- Complete RTL-to-GDS implementation
- Timing-aware physical design
- Open-source ASIC flow
- Nangate45 standard cell library
- Reports for timing, area, and power
- Final routed layout (GDSII)

---

## Design Specifications

| Parameter | Value |
|-----------|-------|
| Design | 4-bit Arithmetic Calculator |
| RTL Language | Verilog HDL |
| Technology Library | Nangate45 |
| Design Flow | RTL → GDSII |
| Target | ASIC Implementation |

---

# RTL-to-GDS Flow

```
Verilog RTL
      │
      ▼
Logic Synthesis
      │
      ▼
Gate-Level Netlist
      │
      ▼
Floorplanning
      │
      ▼
Placement
      │
      ▼
Clock Tree Synthesis
      │
      ▼
Routing
      │
      ▼
Static Timing Analysis
      │
      ▼
DRC / Verification
      │
      ▼
Final GDSII
```

---

## Project Directory

```
RTL-to-GDS-Calculator/
│
├── RTL/                    # Verilog source files
├── scripts/                # Synthesis & PnR scripts
├── reports/
│   ├── synthesis/
│   ├── placement/
│   ├── timing/
│   └── routing/
├── results/
│   ├── netlist/
│   ├── DEF/
│   ├── LEF/
│   ├── GDS/
│   └── SPEF/
├── images/                 # Layout screenshots
├── docs/
└── README.md
```

---

## ASIC Design Flow

### 1. RTL Design
The calculator was designed in **Verilog HDL** using synthesizable RTL coding practices.

### 2. Logic Synthesis
The RTL was synthesized into a gate-level netlist using the Nangate45 standard cell library.

### 3. Floorplanning
The core area, IO placement, and power planning were established before physical implementation.

### 4. Placement
Standard cells were placed while minimizing wirelength and optimizing timing.

### 5. Clock Tree Synthesis (CTS)
A balanced clock distribution network was generated to minimize clock skew.

### 6. Routing
Global and detailed routing connected all signal nets while satisfying design rules.

### 7. Static Timing Analysis
Timing reports were generated to verify setup and hold timing across the design.

### 8. Physical Verification
Design rule checks (DRC) were performed before generating the final layout.

### 9. GDSII Generation
The completed physical layout was exported as a GDSII file for fabrication.

---

## Tools Used

| Tool | Purpose |
|------|---------|
| Verilog HDL | RTL Design |
| Yosys | Logic Synthesis |
| OpenROAD | Physical Design |
| OpenSTA | Static Timing Analysis |
| Nangate45 Library | Standard Cell Library |

---

## Results

The project successfully demonstrates:

- RTL-to-GDS implementation
- Successful logic synthesis
- Physical implementation
- Timing analysis
- Area optimization
- Routed ASIC layout generation

---

## Learning Outcomes

Through this project, I gained practical experience in:

- RTL Design using Verilog
- ASIC Design Flow
- Logic Synthesis
- Floorplanning
- Standard Cell Placement
- Clock Tree Synthesis
- Routing
- Static Timing Analysis
- Physical Verification
- GDSII Generation
- Open-source EDA tools

---

## Future Improvements

- Extend to 8-bit/16-bit calculator
- Pipeline architecture
- Low-power optimization
- Multi-cycle operation
- DFT (Design for Testability)
- Formal Verification
- Power-aware physical implementation

---

## References

- OpenROAD Project
- Yosys Open Synthesis Suite
- Nangate Open Cell Library
