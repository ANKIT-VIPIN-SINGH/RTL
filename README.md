# RTL Design & Verification

A growing portfolio of digital design projects focused on RTL development, functional verification, and FPGA-oriented implementation using Verilog and SystemVerilog.

**Author:** Ankit Singh  
**Repository:** [ANKIT-VIPIN-SINGH/RTL-DESIGN-AND-VERIFICATION](https://github.com/ANKIT-VIPIN-SINGH/RTL-DESIGN-AND-VERIFICATION)

---

## Repository Overview

This repository documents my learning and implementation work in digital hardware design. Each project is organized separately and is intended to include its RTL, verification environment, simulation instructions, and supporting documentation as it develops.

### Current Projects

| Project | Location | Status |
|---|---|---|
| Synchronous FIFO | [`Memory_Design/Synchronous_FIFO/`](Memory_Design/Synchronous_FIFO/) | RTL draft; verification not yet added |

> **Current status:** The repository currently contains the synchronous FIFO RTL source. A testbench, reproducible simulation flow, and simulation or synthesis results have not yet been committed. The design is therefore a work in progress and should not be considered verified or production-ready.

## Repository Structure

```text
RTL-DESIGN-AND-VERIFICATION/
├── Memory_Design/
│   └── Synchronous_FIFO/
│       ├── RTL/
│       │   └── FIFO.v
│       └── README.md
├── LICENSE
└── README.md
```

Additional project directories and verification collateral will be added as the repository grows. Only files that are actually in use should be committed; planned or empty directories are intentionally omitted.

## Design and Verification Goals

- Write clear, synthesizable RTL with documented interfaces and parameter constraints.
- Develop self-checking testbenches and reference models.
- Verify reset behavior, normal operation, boundary conditions, and corner cases.
- Use simulation and waveform inspection to debug designs.
- Run linting and synthesis checks where the relevant tool flow is available.
- Record commands, tool versions, and test results so that designs are reproducible.

## Tools

The following open-source tools are suitable for the intended workflow:

| Tool | Intended use |
|---|---|
| Icarus Verilog | Verilog/SystemVerilog compilation and simulation |
| GTKWave | Waveform viewing and debugging |
| Verilator | RTL linting and additional verification workflows |
| Yosys | RTL synthesis and design inspection |

Tool use and results will be documented per project. A tool is not implied to have been run merely because it appears in this list.

## Roadmap

- [ ] Review and complete the synchronous FIFO RTL.
- [ ] Add a self-checking FIFO testbench.
- [ ] Verify reset, read/write control, full/empty handling, simultaneous operations, and pointer wraparound.
- [ ] Add reproducible simulation scripts and document passing test results.
- [ ] Add lint and synthesis checks.
- [ ] Expand the repository with additional memory and digital-design projects.

## License

Unless a project or file explicitly states otherwise, this repository is licensed under the [MIT License](LICENSE).
