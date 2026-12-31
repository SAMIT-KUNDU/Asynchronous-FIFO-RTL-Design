# FIFO Underflow and Empty-Flag Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** The FIFO was kept empty after reset, and five consecutive read requests were applied without performing any write operation. The test verifies that read requests are blocked while the FIFO is empty.

## Simulation Waveform

![FIFO Underflow Simulation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/underflow_empty.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 0–32 ns | Reset | Active-low reset `rst_n` remains LOW. |
| 32 ns | Reset released | `rst_n` becomes HIGH. |
| 56 ns | Read request begins | `rd_en` becomes HIGH while `empty` remains asserted. |
| 63–119 ns | Read attempts | Five read-clock rising edges occur while the FIFO is empty. |
| 63–119 ns | Empty protection | `empty` remains HIGH and the read pointer `rbin` remains unchanged at 0. |
| 126 ns | Read request disabled | `rd_en` becomes LOW. |
| 146 ns | Simulation ends | The FIFO remains empty with the read pointer unchanged. |

## Key Observations

- The Empty flag remains HIGH throughout the test because no data is written into the FIFO.
- Read requests are blocked while the FIFO is empty.
- The read pointer does not advance during invalid read attempts.
- The output `dout` remains unknown (`XX`) because no valid data has been stored in memory.
- No underflow occurs, confirming correct empty-state protection.
