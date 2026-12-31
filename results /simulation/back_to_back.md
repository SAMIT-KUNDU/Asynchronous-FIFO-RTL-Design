# FIFO Back-to-Back Operation Verification

**Configuration:** Data Width = 8 bits | FIFO Depth = 8 | Write Clock Period = 10 ns | Read Clock Period = 14 ns

**Operation Summary:** Eight consecutive write operations were performed using data values A0–A7, followed by eight consecutive read operations. A three-cycle read-clock synchronization interval was provided between the write and read sequences.

## Simulation Waveform

![FIFO Back-to-Back Simulation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/back_to_back.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 32 ns | Reset released | `rst_n` becomes HIGH. |
| 40–120 ns | Write enable | `wr_en` remains HIGH during the consecutive write sequence. |
| 45–115 ns | Accepted writes | Eight data values (A0–A7) are written on successive rising edges of `wr_clk`. |
| 115 ns | FIFO becomes full | The eighth write completes and the Full condition is asserted. |
| 120 ns | Write disabled | `wr_en` becomes LOW after all eight writes. |
| 126–154 ns | Synchronization interval | Three falling edges of `rd_clk` are allowed for pointer synchronization. |
| 154 ns | Read enabled | `rd_en` becomes HIGH. |
| 161–259 ns | Accepted reads | Eight consecutive read operations retrieve A0–A7 on rising edges of `rd_clk`. |
| 266 ns | Read disabled | `rd_en` becomes LOW after the eight read requests. |
| 296 ns | Simulation ends | The simulation terminates after the final 30 ns delay. |

## Key Observations

- Eight consecutive write operations successfully fill the FIFO.
- The Full flag indicates that no additional write can be accepted while the FIFO is full.
- Independent write and read clocks operate at different frequencies.
- The three-cycle synchronization interval allows the read domain to observe the updated write pointer.
- All eight data values are retrieved in the correct sequential order.
- The read pointer advances through all eight locations and wraps around correctly.
