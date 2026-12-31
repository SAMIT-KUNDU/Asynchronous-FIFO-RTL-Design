# FIFO Simultaneous Read and Write Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** Four initial data values (A0–A3) were written into the FIFO. After the FIFO became non-empty, six additional write operations (B0–B5) and six read operations were performed concurrently using independent clocks.

## Simulation Waveform

![FIFO Simultaneous Operation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/simultaneous_operation.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 32 ns | Reset released | `rst_n` becomes HIGH. |
| 45–75 ns | Initial writes | Four data values (A0–A3) are written on successive rising edges of `wr_clk`. |
| 90 ns | Initial write disabled | `wr_en` becomes LOW. |
| 119 ns | FIFO becomes non-empty | Synchronized write pointer is reflected in the Empty-flag logic. |
| 120 ns | Concurrent write begins | `wr_en` becomes HIGH and data B0 is applied. |
| 125–175 ns | Concurrent writes | Six data values (B0–B5) are written on successive rising edges of `wr_clk`. |
| 126 ns | Concurrent read begins | `rd_en` becomes HIGH. |
| 133–203 ns | Read operations | Six read-clock rising edges retrieve the queued data in sequence. |
| 180 ns | Write disabled | `wr_en` becomes LOW after six additional writes. |
| 210 ns | Read disabled | `rd_en` becomes LOW after six read requests. |
| 250 ns | Simulation ends | Simulation terminates after the final 40 ns delay. |

## Key Observations

- Initial writes establish valid data in the FIFO before concurrent operation begins.
- Write and read operations run concurrently using independent clock domains.
- The two pointers progress independently while data is transferred.
- The read sequence preserves FIFO ordering: A0–A3 followed by B0–B1.
- The Empty flag and synchronized pointers respond to the ongoing read/write activity.
