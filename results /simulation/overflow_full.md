# FIFO Overflow and Full-Flag Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** Eight data values (`A0`–`A7`) were written into the FIFO to fill all available locations. An additional write request with data `A8` was then applied to verify that the Full flag prevents overflow.

## Simulation Waveform

![FIFO Overflow Verification](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/overflow_full.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 32 ns | Reset released | `rst_n` becomes HIGH. |
| 40 ns | Write sequence begins | `wr_en` becomes HIGH and the first data `A0` is applied. |
| 45–115 ns | Accepted writes | Eight data values (`A0`–`A7`) are sequentially written into the FIFO. |
| 115 ns | FIFO becomes full | Write pointer reaches 8 and `full` is asserted. |
| 120 ns | Write request disabled | `wr_en` becomes LOW after the normal write sequence. |
| 130 ns | Ninth write attempt | `wr_en` becomes HIGH and input data `A8` is applied. |
| 135 ns | Overflow protection | `full` remains HIGH, `mem_wr_en` remains LOW and `wbin` stays at 8. |
| 140 ns | Write request disabled | `wr_en` becomes LOW. |

## Key Observations

- All eight available FIFO locations are successfully filled with data `A0`–`A7`.
- The Full flag is asserted when the write pointer reaches the full condition.
- The ninth write request (`A8`) is rejected while `full` is HIGH.
- `mem_wr_en` remains LOW during the attempted overflow, preventing an unwanted memory write.
- The write pointer remains unchanged at 8, confirming correct overflow protection.
