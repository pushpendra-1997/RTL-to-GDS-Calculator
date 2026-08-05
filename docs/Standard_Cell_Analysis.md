# Standard Cell Analysis

## Overview

After technology mapping, the synthesized RTL is transformed into a network of standard cells from the Nangate45 Open Cell Library. Instead of implementing logic using generic AND, OR and NOT gates, the synthesis engine (ABC) selects optimized standard cells that minimize area, propagation delay, and power consumption.

Understanding these cells is essential because they directly determine the timing and physical characteristics of the final ASIC.

---

# What is a Standard Cell?

A standard cell is a pre-designed and pre-characterized digital logic block provided by a semiconductor library.

Each cell contains:

- Transistor-level implementation
- Physical layout (LEF)
- Timing model (.lib)
- Power model
- Area information

These cells serve as the building blocks of an ASIC.

---

# Technology Mapping

Technology mapping replaces generic Boolean logic with cells available in the target library.

Example:

Generic Logic

```
AND
 ↓
OR
 ↓
NOT
```

may become

```
AOI21_X1
```

This reduces:

- Area
- Delay
- Routing complexity
- Dynamic power

---

# Cell Naming Convention

Example:

```
AOI21_X1
```

Meaning:

| Part | Description |
|------|-------------|
| AOI | AND-OR-Invert |
| 21 | Two inputs in first gate, one input in second gate |
| X1 | Drive strength |

Larger drive strengths include:

- X1
- X2
- X4
- X8

Higher drive strength increases driving capability but also increases area and power.

---

# Cells Used in this Project

---

## INV_X1

Function:

```
Y = NOT(A)
```

Purpose:

- Signal inversion
- Clock inversion
- Buffer chains
- Logic optimization

---

## BUF_X1

Function:

```
Y = A
```

Purpose:

- Improve fanout
- Reduce delay
- Drive long wires

---

## NAND2_X1

Function:

```
Y = !(A & B)
```

Why important?

NAND gates are among the fastest and smallest CMOS logic gates.

---

## NOR2_X1

Function:

```
Y = !(A | B)
```

Often used in:

- Decoder logic
- Control logic
- FSM implementation

---

## XOR2_X1

Function:

```
Y = A XOR B
```

Applications:

- Addition
- Subtraction
- Comparators
- Parity generation

Your arithmetic datapath contains several XOR gates because addition and subtraction require bitwise XOR operations.

---

## XNOR2_X1

Function:

```
Y = !(A XOR B)
```

Applications:

- Equality comparison
- Carry generation
- Comparator logic

---

## AOI21_X1

AOI means

```
AND

↓

OR

↓

NOT
```

Logic equation

```
Y = !((A & B) | C)
```

Advantages

Instead of

```
AND

↓

OR

↓

NOT
```

using three gates,

the library provides

```
AOI21
```

as a single optimized gate.

Benefits:

- Lower delay
- Lower power
- Smaller area

---

## OAI21_X1

OAI means

```
OR

↓

AND

↓

NOT
```

Equation

```
Y = !((A | B) & C)
```

Commonly used after Boolean optimization.

---

## OAI221_X1

This is a larger complex gate combining several OR and AND operations followed by inversion.

Purpose:

- Replace multiple logic levels
- Reduce propagation delay
- Improve timing

ABC often chooses these gates in arithmetic datapaths.

---

## DFFR_X1

This is one of the most important cells in the design.

Meaning:

```
D
Flip-Flop

with

Asynchronous Reset
```

Pins include

```
D

CK

RN

Q

QN
```

The presence of RN explains why OpenSTA generated recovery timing reports.

---

# Why Complex Gates?

Consider this logic

```
(A & B)

↓

OR C

↓

NOT
```

Without optimization

```
AND

↓

OR

↓

NOT
```

Three gate delays.

Technology mapping

↓

```
AOI21
```

One gate delay.

Benefits

- Smaller area
- Lower delay
- Lower power
- Better timing closure

---

# Drive Strength

Cells ending with

```
X1
```

have minimum drive strength.

Larger cells

```
X2

X4

X8
```

can drive larger capacitances.

During physical optimization, tools may resize cells to meet timing.

---

# Why Didn't We See AND Gates?

One common interview question is:

> "Why don't synthesized ASIC netlists contain many AND or OR gates?"

Answer:

ASIC libraries are optimized around NAND, NOR, AOI, OAI, XOR and other complex gates because they provide better transistor efficiency and timing.

---

# Connection with STA

Every standard cell contributes:

- Cell delay
- Output slew
- Input capacitance
- Setup time
- Hold time

OpenSTA reads these values from the Liberty file to calculate timing.

---

# Connection with Physical Design

Each standard cell also has:

- Width
- Height
- Pins
- Metal layers
- Placement rules

These are described in the LEF file and used by OpenROAD during placement and routing.

---

# Summary

Technology mapping transformed the RTL implementation into an optimized network of Nangate45 standard cells.

The use of complex logic cells such as AOI21, OAI21, and OAI221 reduced logic depth, improved timing performance, and prepared the design for efficient physical implementation.

