# Asynchronous FIFO RTL Design

**Design and Verification of a Parameterized Asynchronous FIFO using Verilog HDL**

## 1. Project Overview

This project implements an Asynchronous First-In-First-Out (FIFO) buffer using Verilog HDL. It enables data transfer between two independent clock domains operating at different frequencies and phases.

The design incorporates binary and Gray-code pointers, two-stage synchronizers, and independent Full and Empty detection logic to manage data transfer across the clock domains.

RTL simulation, functional verification, and synthesis were performed using Xilinx Vivado.

## 2. Design Specifications

| Specification | Configuration |
|---|---|
| Data Width | 8 bits |
| FIFO Depth | 8 entries |
| Address Width | 3 bits |
| Pointer Width | 4 bits |
| Write Clock | Independent (`wr_clk`) |
| Read Clock | Independent (`rd_clk`) |
| Reset | Active-low asynchronous |
| HDL | Verilog |
| Design Tool | Xilinx Vivado |
| Target FPGA | `xc7a12ticsg325-1L` |

## 3. Architecture and RTL Implementation

The FIFO consists of two independent control domains connected through a shared memory array.
For detailed block diagrams and operation-level explanations, see the [FIFO Architecture Documentation](docs/architecture.md).

### RTL Modules

| Module | Function |
|---|---|
| `asynchronous_fifo.v` | Top-level controller, pointer management and status flag generation |
| `binary_to_gray.v` | Binary-to-Gray code conversion |
| `synchronizer.v` | Two-stage pointer synchronization |
| `fifo_memory.v` | FIFO storage with synchronous write and asynchronous read |

### Pointer Management

The design uses 4-bit binary pointers, consisting of 3 address bits and 1 additional wrap-around bit.

The lower three bits select the memory location, while the additional bit distinguishes between successive FIFO cycles after the memory address wraps around.

### Gray Code Conversion

Binary pointers are converted into Gray code using:

\[
G = B \oplus (B >> 1)
\]

Only one bit changes between consecutive Gray-code values, reducing the risk of incoherent multi-bit pointer sampling during clock-domain crossing.

### Clock-Domain Crossing

Two-stage synchronizers transfer Gray-coded pointers between the independent clock domains:

- Write Gray pointer (`wgray`) is synchronized into the read domain using `rd_clk`.
- Read Gray pointer (`rgray`) is synchronized into the write domain using `wr_clk`.

The synchronized pointers are subsequently used for FIFO status detection.

## 4. FIFO Status Detection: Full and Empty Logic

The Full and Empty flags are generated independently using Gray-code pointer comparisons.

### RTL Expressions

**Full Detection:**

```verilog
wfull_next = (wgray_next ==
    {~wq2_rgray[PTR_WIDTH-1:PTR_WIDTH-2],
      wq2_rgray[PTR_WIDTH-3:0]});
```

**Empty Detection:**

```verilog
rempty_next = (rgray_next == rq2_wgray);
```

### Explanation

- **Full:** The next write Gray pointer is compared with the synchronized read Gray pointer after inverting its two most significant bits. A match indicates that the FIFO is Full.
- **Empty:** The next read Gray pointer is compared directly with the synchronized write Gray pointer. Equality indicates that the FIFO is Empty.

The Full flag is registered in the write clock domain (`wr_clk`), whereas the Empty flag is registered in the read clock domain (`rd_clk`).

## 5. Functional Verification

The design was verified using 11 dedicated Verilog testbenches in Xilinx Vivado.

| Testbench | Verification Objective |
|---|---|
| `tb_binary_to_gray.v` | Binary-to-Gray conversion |
| `tb_synchronizer.v` | Two-stage synchronizer operation |
| `tb_fifo_memory.v` | Memory read/write operation |
| `tb_fifo_back_to_back.v` | Continuous write/read operations |
| `tb_fifo_overflow.v` | Overflow prevention |
| `tb_fifo_underflow.v` | Underflow prevention |
| `tb_fifo_simultaneous.v` | Simultaneous read/write operations |
| `tb_fifo_reset.v` | Reset behaviour |
| `tb_fifo_clock.v` | Different clock frequencies and phases |
| `tb_fifo_boundary.v` | Full/Empty boundary conditions and pointer wrap-around |
| `tb_asynchronous_fifo_randomized.v` | Randomized verification using a self-checking scoreboard |

### Randomized Verification

Randomized functional verification was performed using a self-checking scoreboard to check data integrity across accepted write and read transactions.

**Simulation Report:**
![Asynchronous FIFO Randomized Verification Report](randomized_verification_report.png)

## 6. Synthesis and Resource Utilization

RTL synthesis was performed using Xilinx Vivado for the selected FPGA target.

| FPGA Resource | Utilization |
|---|---:|
| Slice LUTs | 26 |
| Slice Registers | 32 |
| LUT as Memory | 8 |
| LUT as Distributed RAM | 8 |
| Block RAM | 0 |

The synthesis report indicates a compact implementation with low reported logic and register utilization for the selected FPGA device.

## 7. Repository Structure


## 7. Repository Structure

```text
Asynchronous-FIFO-RTL-Design/
│
├── README.md
│
├── rtl/
│   ├── asynchronous_fifo.v
│   ├── binary_to_gray.v
│   ├── synchronizer.v
│   └── fifo_memory.v
│
├── testbench/
│   ├── tb_asynchronous_fifo_randomized.v
│   ├── tb_binary_to_gray.v
│   ├── tb_fifo_back_to_back.v
│   ├── tb_fifo_boundary.v
│   ├── tb_fifo_clock.v
│   ├── tb_fifo_memory.v
│   ├── tb_fifo_overflow.v
│   ├── tb_fifo_reset.v
│   ├── tb_fifo_simultaneous.v
│   ├── tb_fifo_underflow.v
│   └── tb_synchronizer.v
│
├── docs/
│   ├── architecture.md
│   └── images/
│       └── *.png
│
├── results/
│   ├── simulation/
│   └── synthesis/
│
└── LICENSE
```



## 8. Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Git
- GitHub

## 9. Author

---

**Samit Kundu**

B.Tech in Electronics and Telecommunication Engineering

Indian Institute of Engineering Science and Technology (IIEST), Shibpur

GitHub: [SAMIT-KUNDU](https://github.com/SAMIT-KUNDU)

---
