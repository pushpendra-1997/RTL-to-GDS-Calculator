# RTL Design

## Introduction

The Arithmetic Processing Unit (APU) is implemented using synthesizable Verilog HDL following a modular RTL design methodology. The design has been developed to demonstrate a complete ASIC front-end implementation flow while maintaining portability across FPGA and ASIC design environments.

The RTL architecture follows synchronous digital design principles with a single system clock and standard-cell compatible coding style.

---

# RTL Design Methodology

The RTL implementation follows the hierarchy shown below.

```
                  calculator (Top Module)
                          │
      ┌───────────────────┼───────────────────┐
      │                   │                   │
      ▼                   ▼                   ▼
 Controller         Arithmetic Unit      Registers
                           │
        ┌──────────┬────────┼────────┬─────────┐
        ▼          ▼        ▼        ▼
     Adder   Subtractor  Multiplier Divider
```

---

# Top-Level Module

The top-level module interfaces all functional blocks and controls data movement across the datapath.

Major responsibilities include:

- Accepting external inputs
- Registering operands
- Selecting arithmetic operation
- Generating output
- Synchronizing all operations using a common clock

---

# Arithmetic Operations

The design supports the following arithmetic operations.

| Operation | Description |
|-----------|-------------|
| Addition | Two's complement addition |
| Subtraction | Two's complement subtraction |
| Multiplication | Binary multiplication |
| Division | Integer division |

---

# Register Transfer Level Operation

Each arithmetic operation proceeds through the following sequence.

```
Input Operands

↓

Input Registers

↓

Arithmetic Logic

↓

Output Register

↓

Result
```

The use of intermediate registers improves timing closure and enables efficient synthesis into standard-cell based ASIC implementations.

---

# Coding Style

The RTL has been written using synthesizable Verilog constructs.

Design guidelines followed include:

- Fully synthesizable RTL
- Positive-edge triggered sequential logic
- Combinational logic using continuous assignments
- Non-blocking assignments for sequential logic
- Blocking assignments for combinational logic
- Modular hierarchy
- Parameterizable design philosophy

---

# Clocking

The entire design operates from a single system clock.

Characteristics:

- Single clock domain
- Positive-edge triggered flip-flops
- Synchronous data transfer
- Deterministic operation

---

# Reset Strategy

An asynchronous active-low reset initializes all sequential elements to known states during system startup.

This simplifies verification and guarantees deterministic behavior after reset assertion.

---

# Design Hierarchy

```
calculator

├── Controller

├── Register Bank

├── Arithmetic Unit

│      ├── Adder

│      ├── Subtractor

│      ├── Multiplier

│      └── Divider

└── Output Register
```

---

# RTL Design Considerations

The implementation has been developed considering ASIC synthesis requirements.

Important considerations include:

- Hierarchical RTL organization
- Technology-independent RTL
- Standard-cell compatibility
- Efficient logic synthesis
- Timing-aware implementation
- Modular verification

---

# Verification Strategy

Functional correctness of each arithmetic operation is verified through an independent Verilog testbench prior to synthesis.

Simulation verifies:

- Addition
- Subtraction
- Multiplication
- Division
- Reset functionality
- Sequential operation

---

# ASIC Readiness

The RTL has been designed to support the complete ASIC implementation flow including:

- Logic synthesis
- Technology mapping
- Static Timing Analysis
- Floorplanning
- Placement
- Clock Tree Synthesis
- Routing
- GDSII generation

