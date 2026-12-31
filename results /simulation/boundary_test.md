# FIFO Boundary Condition Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** This test verifies the FIFO's boundary conditions, including the Empty-to-non-empty transition, filling all eight memory locations, Full flag assertion, pointer wrap-around, and Full flag deassertion after a read operation.

## Simulation Waveform
![FIFO Boundary Test](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/boundary_test.png?raw=true)
## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 0–20 ns | Reset | Active-low reset `rst_n` remains LOW. |
| 20 ns | Reset released | `rst_n` becomes HIGH. |
| 30 ns | First write enabled | `wr_en` becomes HIGH and data `11` is applied. |
| 35 ns | First accepted write | Data `11` is written into FIFO location 0. |
| 40 ns | First write disabled | `wr_en` becomes LOW. |
| 80–145 ns | Remaining writes | Data values `12`–`18` are written on successive rising edges of `wr_clk`. |
| 145 ns | FIFO becomes full | The write pointer reaches `1000` (binary), and the Full flag is asserted. |
| 150 ns | Write disabled | `wr_en` becomes LOW after all eight locations are filled. |
| 210 ns | Read enabled | `rd_en` becomes HIGH to initiate one read operation. |
| 217 ns | Read accepted | The first stored data is read and the read pointer advances to 1. |
| 224 ns | Read disabled | `rd_en` becomes LOW. |
| 225–245 ns | Pointer synchronization | The updated read pointer propagates through the two-stage synchronizer into the write clock domain. |
| 245 ns | Full deasserted | The synchronized read pointer allows the Full flag to deassert. |
| 250 ns | Final verification | The test checks that the Full flag has deasserted after the read operation. |

## Key Observations

- The first accepted write causes the FIFO to transition from Empty to non-empty after write-pointer synchronization.
- All eight FIFO locations are filled successfully.
- The write pointer reaches `1000` (binary), confirming the wrap-bit transition at the full boundary.
- The Full flag prevents further accepted writes when the FIFO is full.
- After one accepted read, the updated read pointer is synchronized into the write domain.
- The Full flag deasserts once the synchronized read pointer indicates available space.

**Verification Result:** The test checks the Empty transition, full-capacity boundary, write-pointer wrap-around, and Full flag recovery after a read operation.
