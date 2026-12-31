# FIFO Simultaneous Read and Write Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** Four initial data values (A0–A3) were written into the FIFO. After the FIFO became non-empty, six additional write operations (B0–B5) and six read operations were initiated concurrently using independent clocks.

## Simulation Waveform

![FIFO Simultaneous Operation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/simultaneous_operation.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 32 ns | Reset released | `rst_n` becomes HIGH. |
| 45–75 ns | Initial writes | Four data values (A0–A3) are written on successive rising edges of `wr_clk`. |
| 80 ns | Initial write disabled | `wr_en` becomes LOW. |
| 105 ns | FIFO becomes non-empty | The synchronized write pointer reaches the read domain and `empty` deasserts. |
| 110 ns | Concurrent write enabled | `wr_en` becomes HIGH and data B0 is applied. |
| 112 ns | Concurrent read enabled | `rd_en` becomes HIGH. |
| 115–165 ns | Accepted writes | Six data values (B0–B5) are written on successive rising edges of `wr_clk`. |
| 119–189 ns | Accepted reads | Six read operations retrieve A0, A1, A2, A3, B0 and B1 in order. |
| 170 ns | Write disabled | `wr_en` becomes LOW after the six additional writes. |
| 196 ns | Read disabled | `rd_en` becomes LOW after six read-clock falling edges. |
| 236 ns | Simulation ends | Simulation terminates after the final 40 ns delay following completion of both branches. |

## Key Observations

- Four initial writes establish valid data before concurrent operation begins.
- Read and write operations proceed independently using different clock domains.
- Six additional writes and six reads are performed concurrently.
- FIFO ordering is maintained: the six read values are A0–A3 followed by B0–B1.
- The remaining B2–B5 values stay in the FIFO after the read sequence.
