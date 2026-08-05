# Static Timing Analysis (STA)

## Overview

Static Timing Analysis (STA) is used to verify that a synthesized digital circuit satisfies all timing constraints without requiring exhaustive simulation. Unlike functional simulation, STA evaluates every valid timing path in the design mathematically using the timing information contained in the Liberty (.lib) file.

In this project, STA was performed using **OpenSTA** after technology mapping to the Nangate45 Open Cell Library.

---

# STA Flow

```
Technology-Mapped Netlist
            │
            ▼
      Liberty (.lib)
            │
            ▼
      Constraints (.sdc)
            │
            ▼
         OpenSTA
            │
            ▼
Setup Analysis
Hold Analysis
Recovery Analysis
Timing Reports
```

---

# Timing Inputs

The STA flow uses three primary inputs:

## 1. Gate-Level Netlist

Generated after synthesis and technology mapping.

Example:

```
calculator_nangate_netlist.v
```

This netlist contains actual standard cells such as:

- DFFR_X1
- AOI21_X1
- OAI21_X1
- NAND3_X1
- XOR2_X1

---

## 2. Liberty File

```
NangateOpenCellLibrary_typical.lib
```

The Liberty file provides:

- Cell delays
- Setup times
- Hold times
- Recovery times
- Removal times
- Slew information
- Output loading models

---

## 3. SDC Constraints

Example constraints used:

```tcl
create_clock -name clk -period 10 [get_ports clk]

set_clock_uncertainty 0.1 [get_clocks clk]

set_input_delay 0.5 -clock clk \
    [get_ports {A[*] B[*] OP[*] start}]

set_output_delay 0.5 -clock clk \
    [get_ports Result]

set_load 0.05 [get_ports Result]

set_input_transition 0.05 \
    [get_ports {A[*] B[*] OP[*] start}]
```

---

# Timing Constraints

## Clock

A single synchronous clock drives the entire design.

```
Clock Period = 10 ns
```

---

## Clock Uncertainty

Clock uncertainty accounts for:

- Clock jitter
- Clock skew
- Modeling uncertainty

```
Clock Uncertainty = 0.1 ns
```

---

## Input Delay

Represents the arrival time of external signals before entering the ASIC.

```
Input Delay = 0.5 ns
```

---

## Output Delay

Represents the timing budget allocated to external receiving logic.

```
Output Delay = 0.5 ns
```

---

## Input Transition

Models the finite rise/fall time of incoming signals.

```
Input Transition = 0.05 ns
```

---

## Output Load

Models the capacitance driven by the output pins.

```
Output Load = 0.05 pF
```

---

# Setup Analysis

Setup timing verifies that data reaches the destination flip-flop sufficiently before the next clock edge.

The setup condition is:

```
Arrival Time < Required Time
```

For the 10 ns clock constraint:

```
Data Arrival Time = 0.87 ns

Data Required Time = 9.86 ns

Slack = +8.99 ns
```

Since slack is positive,

```
Setup Timing = PASSED
```

---

# Hold Analysis

Hold timing ensures that data remains stable immediately after the active clock edge.

The hold condition is:

```
Arrival Time > Hold Requirement
```

Hold analysis is independent of clock frequency because both launch and capture occur on the same clock edge.

---

# Recovery Analysis

Since the design contains asynchronous reset signals (DFFR_X1), OpenSTA also performs recovery timing checks.

Recovery timing verifies that reset is released sufficiently before the active clock edge.

---

# Critical Path

The setup critical path observed during timing analysis passes through several technology-mapped standard cells.

Example cells observed include:

```
XOR2_X1

↓

OR2_X1

↓

AOI21_X1

↓

OAI21_X1

↓

XNOR2_X1

↓

NAND3_X1

↓

OAI221_X1

↓

Destination Flip-Flop
```

This represents the longest combinational delay between two sequential elements.

---

# Standard Cells in Timing Path

During technology mapping, ABC selected complex standard cells to minimize delay and area.

Examples include:

| Cell | Function |
|------|----------|
| INV_X1 | Inverter |
| XOR2_X1 | Exclusive OR |
| XNOR2_X1 | Exclusive NOR |
| NAND3_X1 | Three-input NAND |
| AOI21_X1 | AND-OR-Invert |
| OAI21_X1 | OR-AND-Invert |
| OAI221_X1 | Complex combinational gate |
| DFFR_X1 | D Flip-Flop with asynchronous reset |

---

# Understanding the STA Report

A typical timing report consists of:

Launch Flip-Flop

↓

Clock Arrival

↓

Clock-to-Q Delay

↓

Combinational Cell Delays

↓

Destination Flip-Flop

↓

Setup/Hold Requirement

↓

Slack Calculation

Each standard cell contributes propagation delay according to the Liberty timing model.

---

# Worst Negative Slack (WNS)

Worst Negative Slack indicates the most critical setup timing path.

For this project:

```
WNS = 0.00 ns
```

No setup timing violations were observed.

---

# Total Negative Slack (TNS)

Total Negative Slack represents the cumulative setup violations across the design.

```
TNS = 0.00 ns
```

This indicates that all analyzed setup paths satisfy the specified timing constraints.

---

# Timing Observations

Key observations from timing analysis include:

- Successful timing closure for the specified clock period.
- Technology mapping selected complex logic cells to reduce logic depth.
- Positive setup slack demonstrates adequate timing margin.
- Output loading and input transition constraints influenced cell delays.
- Clock uncertainty reduced the available timing budget, providing a more realistic analysis.

---

# Significance of STA

Static Timing Analysis provides confidence that the synthesized design can operate reliably at the target clock frequency before proceeding to physical implementation.

The generated timing reports serve as the primary reference for floorplanning, placement, clock tree synthesis, routing, and post-layout timing verification.

