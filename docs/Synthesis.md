# Logic Synthesis and Technology Mapping

## Overview

Logic synthesis is the process of transforming a Register Transfer Level (RTL) description into a gate-level netlist that can be implemented using a target semiconductor technology.

In this project, the synthesis flow was implemented using **Yosys** as the synthesis engine and **ABC** for technology mapping and logic optimization.

The target technology library used throughout the implementation is the **Nangate45 Open Cell Library**.

---

# Synthesis Flow

```
Verilog RTL
      │
      ▼
RTL Parsing
      │
      ▼
Hierarchy Check
      │
      ▼
Process Conversion
      │
      ▼
Logic Optimization
      │
      ▼
Technology Mapping (ABC)
      │
      ▼
Standard Cell Netlist
```

---

# Yosys Synthesis Script

The synthesis flow follows the sequence shown below.

```tcl
read_verilog rtl/*.v

hierarchy -top calculator

proc
opt

fsm
opt

memory
opt

techmap
opt

flatten

abc -liberty libs/NangateOpenCellLibrary_typical.lib

stat

write_verilog reports/calculator_nangate_netlist.v
```

---

# Synthesis Stages

## 1. RTL Parsing

Yosys reads all Verilog source files and converts them into its internal RTL Intermediate Representation (RTLIL).

At this stage:

- Syntax is verified
- Module hierarchy is created
- Parameters are resolved
- RTL database is generated

---

## 2. Hierarchy Checking

```
hierarchy -top calculator
```

This command specifies the top-level module of the design.

It ensures:

- All modules are connected
- Missing modules are detected
- Design hierarchy is verified

---

## 3. Process Conversion

```
proc
```

High-level Verilog constructs are converted into primitive logic.

Examples include:

- always blocks
- if-else statements
- case statements

These are translated into multiplexers, flip-flops and combinational logic.

---

## 4. Logic Optimization

```
opt
```

Optimization removes redundant hardware.

Typical optimizations include:

- Constant propagation
- Dead logic removal
- Wire simplification
- Boolean optimization
- Equivalent logic removal

This stage reduces both area and logic depth.

---

## 5. FSM Extraction

```
fsm
```

Finite State Machines are recognized and optimized.

Benefits include:

- Reduced logic
- Better state encoding
- Improved synthesis quality

---

## 6. Memory Mapping

```
memory
```

Memory constructs are transformed into synthesizable hardware.

For this project, memory inference is minimal since the design primarily consists of arithmetic datapath logic and registers.

---

## 7. Technology Mapping Preparation

```
techmap
```

Generic arithmetic operators are decomposed into technology-independent gate structures before final mapping.

Examples include:

- Adders
- Multipliers
- Comparators
- Multiplexers

---

## 8. Technology Mapping

```
abc -liberty NangateOpenCellLibrary_typical.lib
```

ABC performs the final optimization and maps the generic logic network into real standard cells available in the Nangate45 technology library.

During this stage, ABC attempts to minimize:

- Logic depth
- Cell area
- Number of gates
- Estimated delay

subject to the timing characteristics defined in the Liberty (.lib) file.

---

# Standard Cells Used

Technology mapping selected cells from the Nangate45 Open Cell Library.

Representative cells include:

| Cell | Function |
|------|----------|
| INV_X1 | Inverter |
| BUF_X1 | Buffer |
| NAND2_X1 | 2-input NAND |
| NOR2_X1 | 2-input NOR |
| XOR2_X1 | XOR gate |
| XNOR2_X1 | XNOR gate |
| AOI21_X1 | AND-OR-Invert |
| OAI21_X1 | OR-AND-Invert |
| AOI22_X1 | AND-OR-Invert |
| OAI221_X1 | Complex combinational gate |
| DFFR_X1 | D Flip-Flop with asynchronous reset |

---

# Why Complex Gates?

One of the major advantages of technology mapping is the replacement of multiple simple gates with a single complex gate.

For example,

Instead of implementing

```
AND
 ↓
OR
 ↓
NOT
```

ABC may directly use

```
AOI21_X1
```

which

- reduces area
- reduces delay
- lowers power consumption
- decreases routing complexity

---

# Generic Netlist vs Technology Netlist

## Generic Netlist

Contains technology-independent logic.

Characteristics:

- AND
- OR
- XOR
- MUX
- Generic DFF

Suitable for functional verification.

---

## Technology Netlist

Contains actual semiconductor standard cells.

Examples:

- NAND2_X1
- INV_X1
- AOI21_X1
- DFFR_X1

Suitable for:

- Timing Analysis
- Physical Design
- Routing
- GDSII generation

---

# Output Files

The synthesis flow generates:

| File | Description |
|------|-------------|
| calculator_netlist.v | Generic gate-level netlist |
| calculator_nangate_netlist.v | Technology-mapped netlist |
| synth.log | Generic synthesis statistics |
| synth_nangate.log | Technology mapping report |

---

# Benefits of Technology Mapping

Technology mapping enables:

- Standard-cell implementation
- Accurate timing estimation
- Area optimization
- Delay optimization
- Physical design compatibility
- Static Timing Analysis

---

# Summary

The synthesis flow successfully transforms the Verilog RTL into a technology-mapped gate-level implementation compatible with the Nangate45 Open Cell Library.

The resulting netlist serves as the starting point for Static Timing Analysis and subsequent physical implementation using OpenROAD.

