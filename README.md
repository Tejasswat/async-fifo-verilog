# Asynchronous FIFO in Verilog

An FPGA-oriented **Asynchronous FIFO** implementation in Verilog using:

- Dual clock domains
- Gray-code pointer synchronization
- Two-stage synchronizers for CDC handling
- Xilinx Block RAM (BRAM) integration
- Full/empty detection using wrap-bit logic

This project was implemented and simulated in **Vivado**.

---

# Features

- Independent read and write clocks
- Gray-code pointer generation
- Clock-domain crossing (CDC) synchronization
- BRAM-based storage instead of register arrays
- Simultaneous read/write support
- Parameterized FIFO depth and data width
- Full and empty flag generation

---

# FIFO Architecture

The FIFO uses:

- **Binary counters** for BRAM addressing
- **Gray-code pointers** for safe clock-domain synchronization
- **2-flop synchronizers** to reduce metastability risk

## Architecture Diagram

![Schematic](docs/Schematic.png)

---

# Why Gray Code?

In asynchronous FIFOs, the read and write pointers cross clock domains.

Using Gray code ensures:
- only **one bit changes at a time**
- reduced metastability issues during synchronization

Binary counters are still used internally for:
- sequential memory addressing
- BRAM access

---

# Project Structure

```text
async-fifo-verilog/
│
├── rtl/
│   ├── async_fifo.v
│   ├── BRAM_FIFO_sv.sv
│   └── BRAM_FIFO.xci
│
├── tb/
│   └── fifo_tb.v
│
├── docs/
│   ├── Waveform.png
│   └── Schematic.png
│
└── README.md
```

---

# Simulation

The FIFO was tested with:
- independent read/write clocks
- simultaneous read and write operations
- reset conditions
- empty/full detection
- BRAM integration

## Simulation Waveform

![Waveform](docs/Waveform.png)

---

# Technologies Used

- Verilog HDL
- Xilinx Vivado
- Xilinx Block Memory Generator IP
- FPGA BRAM Architecture Concepts

---

# Future Improvements

Possible future additions:

- Almost-full / almost-empty flags
- Assertions for verification
- Randomized testbench
- AXI-Stream interface wrapper
- Parameterized BRAM generation
- Formal verification

---

# Learning Outcomes

This project helped reinforce concepts related to:

- Clock Domain Crossing (CDC)
- Gray-code synchronization
- FPGA Block RAM usage
- FIFO pointer architecture
- Metastability mitigation
- Dual-clock digital design

---

# Author

Tejasswat Rajindu