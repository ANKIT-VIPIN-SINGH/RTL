# Synchronous FIFO

**Status:** Work in progress — the RTL is not yet accompanied by a committed testbench or simulation results.

## Overview

This project contains an in-progress RTL implementation of a synchronous first-in, first-out (FIFO) buffer. A synchronous FIFO uses a common clock for read and write operations and preserves the order of stored data.

### Source

- RTL: [`RTL/FIFO.v`](RTL/FIFO.v)

## Declared Parameters

The current RTL source declares the following parameters:

| Parameter | Default value | Intended meaning |
|---|---:|---|
| `DEPTH` | `64` | FIFO storage capacity in entries |
| `WIDTH` | `8` | Data width in bits |

The supported parameter range and implementation constraints still need to be established and verified.

## Declared Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `clk` | Input | 1 bit | Common clock for the FIFO |
| `reset` | Input | 1 bit | Active-high asynchronous reset is indicated by the current RTL sensitivity list |
| `w_en` | Input | 1 bit | Write-enable control input |
| `r_en` | Input | 1 bit | Read-enable control input |
| `d_in` | Input | `WIDTH` bits | Input data bus |
| `d_out` | Output | `WIDTH` bits | Output data bus |
| `full` | Output | 1 bit | FIFO full-status indicator |
| `empty` | Output | 1 bit | FIFO empty-status indicator |

This table reflects the ports declared in the source file. It does not imply that all control conditions or status behavior have been implemented correctly.

## Intended Functional Behavior

The design is intended to behave as a conventional synchronous FIFO:

1. Data accepted by a write operation is stored in the FIFO.
2. A read operation returns the oldest stored item.
3. `empty` indicates that no readable data is available.
4. `full` indicates that no additional data can be accepted.
5. Read and write operations are coordinated using the common clock.

The exact behavior for simultaneous read and write requests, reset release, and attempts to read while empty or write while full must be specified and verified in the RTL and testbench.

## Verification Plan

A self-checking testbench should cover at least:

- Reset assertion and release; initial empty status.
- Single write and single read operations.
- Multiple writes followed by reads, checking first-in/first-out ordering.
- Filling the FIFO and checking the full condition.
- Draining the FIFO and checking the empty condition.
- Read requests while empty and write requests while full.
- Simultaneous read/write requests, including at full and empty boundaries.
- Pointer wraparound and repeated fill/drain cycles.
- Multiple legal `DEPTH` and `WIDTH` parameter configurations.

## Current Verification Status

No testbench or reproducible simulation script is currently committed for this project. No passing simulation, lint, or synthesis result is being claimed at this stage.

Once verification collateral is added, this section should include:

- Simulator and version.
- Exact compile and run commands.
- Test scenarios and pass/fail summary.
- Relevant waveform or synthesis artifacts, where useful.

## Planned Project Layout

```text
Synchronous_FIFO/
├── RTL/
│   └── FIFO.v
├── TB/
│   └── tb_fifo.sv
├── sim/
│   └── run_sim.sh
└── README.md
```

This is a proposed structure. The `TB/` and `sim/` files should be added when they exist; empty placeholder directories are not required.
