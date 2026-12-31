# FIFO Memory Verification

**Configuration:** Data Width = 8 bits | Depth = 8 | Clock Period = 10 ns

**Operation Summary:** Eight data values (0–70, in increments of 10) were sequentially written into memory locations 0–7 and subsequently read back through the asynchronous read port.

## Simulation Waveform

![FIFO Memory Simulation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/fifo_memory.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 10 ns | Write initiation | `wr_en` becomes HIGH and the first write inputs are applied. |
| 15–85 ns | Write operations | Eight data values are stored on successive rising edges of `wr_clk`. |
| 85 ns | Final write | Address 7 is written with data 70. |
| 90 ns | Write disabled | `wr_en` becomes LOW after the write sequence. |
| 100–170 ns | Read operations | `rd_addr` sequentially selects memory locations 0–7, and the corresponding data appears at `rd_data`. |
| 170 ns | Final read | Address 7 returns the expected data value 70. |

## Key Observations

- Memory write is synchronous and occurs on the rising edge of `wr_clk`.
- Memory read is asynchronous and responds to changes in `rd_addr`.
- All eight stored values are retrieved correctly.
- Initial unknown (`X`) output is expected before valid data is written into memory.
