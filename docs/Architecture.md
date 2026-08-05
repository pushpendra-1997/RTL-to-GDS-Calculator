# System Architecture

## Overview

The Arithmetic Calculator is implemented as a synchronous digital ASIC design using a modular RTL architecture. The design performs arithmetic operations on two 4-bit operands under the control of a finite-state controller and generates a 4-bit result along with status signals.

The architecture follows a modular design methodology, enabling independent development, verification, synthesis, and optimization of each functional block.

---

# Top-Level Architecture

```
                     +----------------------+
                     |      Clock & Reset   |
                     +----------+-----------+
                                |
                                v
                     +----------------------+
                     |     Control Logic    |
                     |      (FSM)           |
                     +----------+-----------+
                                |
         +----------------------+----------------------+
         |                                             |
         v                                             v
+------------------+                         +------------------+
| Operand Register |                         | Operand Register |
|       A          |                         |       B          |
+------------------+                         +------------------+
          \                                     /
           \                                   /
            \                                 /
             \                               /
              +-----------------------------+
              |      Arithmetic Unit        |
              |-----------------------------|
              | Addition                    |
              | Subtraction                 |
              | Multiplication              |
              | Division                    |
              +-------------+---------------+
                            |
                            v
                  +----------------------+
                  |   Result Register    |
                  +----------+-----------+
                             |
                             v
                        Result Output
```

---

# Functional Blocks

## 1. Control Unit

The control unit is responsible for sequencing the arithmetic operation based on the selected opcode and control inputs.

Responsibilities include:

- Capturing input operands
- Selecting arithmetic operation
- Controlling datapath
- Register enable generation
- Synchronization with system clock

---

## 2. Datapath

The datapath implements all arithmetic computations.

Operations supported include:

- Addition
- Subtraction
- Multiplication
- Division

The datapath receives operands from input registers and forwards the computed result to the output register.

---

## 3. Operand Registers

Two synchronous registers store:

- Operand A
- Operand B

Advantages:

- Stable input values
- Simplified timing analysis
- Better synthesis optimization
- Reduced combinational glitches

---

## 4. Arithmetic Logic

The arithmetic block consists of dedicated arithmetic modules implemented in Verilog.

Each module is optimized independently and selected through the operation control signal.

---

## 5. Output Register

The output register stores the final arithmetic result before driving external outputs.

Benefits include:

- Registered outputs
- Improved timing closure
- Reduced output glitches
- Easier integration with downstream modules

---

# Clocking Strategy

The design follows a single-clock synchronous architecture.

Characteristics:

- Positive-edge triggered flip-flops
- Common clock domain
- Synchronous data transfers
- Deterministic timing behavior

---

# Reset Strategy

The design incorporates an active-low asynchronous reset for initializing internal registers and ensuring deterministic startup conditions.

---

# Data Flow

```
External Inputs
        │
        ▼
Input Registers
        │
        ▼
Control Unit
        │
        ▼
Arithmetic Datapath
        │
        ▼
Output Register
        │
        ▼
External Outputs
```

---

# ASIC Design Considerations

The architecture was designed considering ASIC implementation requirements:

- Modular RTL hierarchy
- Standard-cell synthesis compatibility
- Timing-driven implementation
- Technology mapping support
- Static Timing Analysis compatibility
- OpenROAD physical implementation flow
- Nangate45 standard-cell library

---

# Design Philosophy

The primary objectives of this architecture are:

- High modularity
- Easy verification
- Technology independence at RTL
- Efficient standard-cell synthesis
- Physical-design readiness
- Scalability for larger arithmetic units

