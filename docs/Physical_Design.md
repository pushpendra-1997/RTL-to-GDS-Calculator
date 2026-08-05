# Physical Design

## Overview

Physical Design transforms the technology-mapped gate-level netlist into a manufacturable integrated circuit layout (GDSII). This stage determines the physical placement of standard cells, routing of interconnects, clock distribution, and ultimately the silicon implementation of the digital design.

In this project, physical implementation is performed using the OpenROAD framework with the Nangate45 Open Cell Library.

---

# Physical Design Flow

```
Technology-Mapped Netlist
            │
            ▼
      Floorplanning
            │
            ▼
 Power Distribution Network
            │
            ▼
 Standard Cell Placement
            │
            ▼
 Clock Tree Synthesis
            │
            ▼
 Global Routing
            │
            ▼
 Detailed Routing
            │
            ▼
 Post-Route Optimization
            │
            ▼
 Post-Layout STA
            │
            ▼
 GDSII Generation
```

---

# Physical Design Inputs

The implementation requires the following design files.

| File | Purpose |
|------|---------|
| calculator_nangate_netlist.v | Technology-mapped gate-level netlist |
| NangateOpenCellLibrary.lef | Standard-cell physical library |
| NangateOpenCellLibrary.tech.lef | Technology rules |
| NangateOpenCellLibrary_typical.lib | Timing library |
| calculator.sdc | Timing constraints |

---

# Floorplanning

## Objective

Floorplanning defines the physical dimensions of the ASIC core and determines the placement region available for standard cells.

Major tasks include:

- Core dimension selection
- Utilization definition
- Aspect ratio selection
- IO pin placement
- Die boundary generation

Outputs:

- Initial DEF
- Core dimensions
- Pin locations

---

# Power Planning

A dedicated power distribution network (PDN) is constructed to deliver stable supply voltage throughout the chip.

Objectives:

- Low IR drop
- Uniform voltage distribution
- Reliable current delivery
- Manufacturable routing

Power nets:

- VDD
- GND

---

# Standard Cell Placement

Placement determines the physical location of every synthesized standard cell.

Placement objectives:

- Minimize wirelength
- Reduce congestion
- Improve timing
- Reduce routing complexity

During placement, OpenROAD optimizes:

- Cell legalization
- Cell overlap removal
- Timing-driven optimization

---

# Clock Tree Synthesis (CTS)

Clock Tree Synthesis distributes the clock signal to all sequential elements.

Objectives:

- Minimize skew
- Reduce insertion delay
- Balance clock paths
- Improve hold timing

Clock buffers and inverters are automatically inserted where necessary.

---

# Routing

Routing connects every placed standard cell using available metal layers.

The routing stage consists of:

## Global Routing

Determines approximate routing resources.

## Detailed Routing

Generates manufacturable routing while satisfying design rules.

Routing objectives:

- Zero DRC violations
- Low congestion
- Minimum wirelength
- Timing closure

---

# Post-Route Optimization

After routing, timing is re-evaluated.

Optimization techniques include:

- Buffer insertion
- Cell resizing
- Net optimization
- Hold fixing

---

# Post-Layout Static Timing Analysis

After extraction of routing parasitics, STA is repeated.

Checks include:

- Setup timing
- Hold timing
- Recovery timing
- Removal timing

This represents the final timing verification before tape-out.

---

# GDSII Generation

The final stage exports the physical layout in GDSII format.

The generated GDSII contains:

- Standard cells
- Metal routing
- Power network
- IO structures
- Complete chip layout

The GDSII database is the file delivered for fabrication.

---

# Physical Design Reports

The implementation flow generates several reports.

| Report | Purpose |
|--------|---------|
| Floorplan Report | Core dimensions |
| Placement Report | Cell utilization |
| CTS Report | Clock skew and insertion delay |
| Routing Report | Routing statistics |
| Congestion Report | Routing congestion |
| STA Report | Timing verification |
| DRC Report | Design rule violations |
| GDSII | Final layout |

---

# Quality Metrics

During physical implementation, the following metrics are monitored.

- Cell utilization
- Core area
- Total wirelength
- Clock skew
- Clock latency
- Worst Negative Slack (WNS)
- Total Negative Slack (TNS)
- Routing congestion
- DRC violations

---

# OpenROAD Flow

The complete implementation flow follows:

RTL

↓

Yosys Synthesis

↓

Technology Mapping

↓

OpenSTA (Pre-layout STA)

↓

OpenROAD Floorplanning

↓

Placement

↓

CTS

↓

Routing

↓

Post-Layout STA

↓

GDSII

---

# Significance

Physical Design bridges the gap between logical functionality and manufacturable silicon. The implementation quality directly influences chip area, timing performance, power consumption, and fabrication success.

