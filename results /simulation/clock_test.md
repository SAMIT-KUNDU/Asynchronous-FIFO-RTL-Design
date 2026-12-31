# FIFO Clock Frequency and Phase Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 20 ns (50 MHz) | Read Clock Period = 10 ns (100 MHz) | Read Clock Initial Delay = 3 ns

**Operation Summary:** This test verifies FIFO operation with independent clocks operating at different frequencies. The read clock runs twice as fast as the write clock and has a 3 ns initial phase offset. Eight data values (11–88) are written sequentially and subsequently read in FIFO order.

## Simulation Waveform
![FIFO Clock Frequency Verification](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/clock.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 0–20 ns | Reset | Active-low reset `rst_n` remains LOW. |
| 20 ns | Reset released | `rst_n` becomes HIGH. |
| 20 ns | Write enabled | `wr_en` becomes HIGH and the first data value `11` is applied. |
| 30–170 ns | Accepted writes | Eight data values (`11`–`88`) are written on successive rising edges of `wr_clk`, at 20 ns intervals. |
| 170 ns | FIFO becomes full | The write pointer reaches `1000` (binary), and the Full flag is asserted. |
| 180 ns | Write disabled | `wr_en` becomes LOW after all eight writes. |
| 183–203 ns | Synchronization interval | Three falling edges of `rd_clk` allow the synchronized write pointer to propagate into the read domain. |
| 203 ns | Full status checked | The testbench checks that the FIFO Full flag is asserted. |
| 213 ns | Read enabled | `rd_en` becomes HIGH. |
| 218–288 ns | Accepted reads | Eight read operations occur on successive rising edges of `rd_clk`, at 10 ns intervals. |
| 218–288 ns | Data retrieval | The output follows FIFO order: `11`, `22`, `33`, `44`, `55`, `66`, `77`, `88`. |
| 288 ns | FIFO becomes empty | The final accepted read advances the read pointer, and the Empty flag is asserted. |
| 293 ns | Read disabled | `rd_en` becomes LOW and the testbench checks the Empty flag. |
| 293 ns | Simulation ends | The simulation terminates after the final checks. |

## Key Observations

- The read clock operates at twice the frequency of the write clock.
- The 3 ns phase offset demonstrates that the two clock domains are not phase-aligned.
- The two pointers progress independently in their respective clock domains.
- All eight data values are retrieved in the correct FIFO order.
- The Full and Empty flags correctly indicate the FIFO boundary conditions.
- The simulation demonstrates correct FIFO operation under different clock frequencies and phases.
