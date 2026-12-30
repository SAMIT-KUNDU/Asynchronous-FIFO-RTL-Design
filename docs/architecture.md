# FIFO Architecture

## 1. Overall FIFO Structure

The following block diagram illustrates the overall architecture of the asynchronous FIFO, showing the write control, read control, dual-port memory, and clock-domain synchronization logic.

![Overall FIFO Architecture](./images/01_overall_fifo_structure.png)

### Architecture Overview

- **Write Control:** Manages incoming data and updates the write pointer.
- **Read Control:** Manages data retrieval and updates the read pointer.
- **Dual-Port FIFO Memory:** Stores data and supports independent write and read operations.
- **Clock Domain Synchronization:** Uses two-stage synchronizers to transfer Gray-coded pointers safely between the independent clock domains.
- **Full and Empty Detection:** Generates status flags based on comparisons between local and synchronized remote pointers.

The write and read operations are controlled independently by `wr_clk` and `rd_clk`, respectively.


---

## 2. Write Operation

The write operation stores incoming data in the FIFO memory when a write request is accepted and the FIFO is not full.

![Write Operation Architecture](./images/02_write_operation.png)

### Write Operation Overview

- **Write Request:** The write operation is initiated when `wr_en` is asserted.
- **Full Check:** The `wfull` flag prevents writing when the FIFO is full.
- **Write Enable:** An accepted write is represented by `write_en = wr_en && !wfull`.
- **Pointer Update:** The binary write pointer increments after an accepted write, and its Gray-code equivalent is generated.
- **Memory Write:** The write address, input data, and write enable are supplied to the FIFO memory.
- **Pointer Synchronization:** The read Gray pointer is passed through a two-stage synchronizer into the write clock domain for full detection.
