# FIFO Reset Behaviour Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns | Active-Low Asynchronous Reset

**Operation Summary:** Four data values (A1–D4) were initially written into the FIFO. An asynchronous reset was then asserted during operation to verify that the FIFO pointers and status flags return to their reset states. After reset release, a new write-read sequence using data 55 was performed to verify normal FIFO operation.

## Simulation Waveform

![FIFO Reset Simulation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/reset.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 0–20 ns | Initial reset | `rst_n` remains LOW and the FIFO is held in reset. |
| 20 ns | Initial reset released | `rst_n` becomes HIGH. |
| 25–55 ns | Initial writes | Four data values (A1, B2, C3, D4) are written sequentially. |
| 70 ns | Write disabled | `wr_en` becomes LOW after the initial write sequence. |
| Approximately 101 ns | Mid-operation reset | `rst_n` becomes LOW, asynchronously resetting FIFO state. |
| Approximately 121 ns | Reset released | `rst_n` becomes HIGH and normal operation can resume. |
| 155 ns | Post-reset write | Data 55 is written into the reset FIFO. |
| 160 ns | Write disabled | `wr_en` becomes LOW. |
| 224 ns | Read enabled | `rd_en` becomes HIGH to read the newly written data. |
| 238 ns | Read disabled | `rd_en` becomes LOW after the read request. |

## Key Observations

- The active-low asynchronous reset clears the FIFO pointers independently of clock edges.
- The `empty` flag is asserted and the `full` flag is deasserted during reset.
- Previously stored FIFO data is no longer considered valid after reset.
- The FIFO successfully accepts new data after reset release.
- The post-reset read operation verifies that normal FIFO functionality resumes correctly.
