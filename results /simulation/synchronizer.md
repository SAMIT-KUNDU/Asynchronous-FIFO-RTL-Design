# Synchronizer Verification

**Configuration:** Data Width = 4 bits | Clock Period = 10 ns | Two-Stage Synchronizer

**Operation Summary:** A 4-bit asynchronous input was applied at regular intervals and passed through a two-stage synchronizer. The output was observed to verify sequential data capture across the two register stages.

## Simulation Waveform
![Synchronizer Simulation](https://github.com/SAMIT-KUNDU/Asynchronous-FIFO-RTL-Design/blob/main/results/images/synchronizer.png)

## Key Waveform Observations

| Timestamp | Signal / Event | Observation |
|---|---|---|
| 0–12 ns | Reset | Active-low reset is asserted and subsequently deasserted at 12 ns. |
| 20 ns | First input transition | `async_in` changes to 1; Stage 1 captures it at 25 ns and Stage 2 at 35 ns. |
| 40 ns | Second input transition | `async_in` changes to 3; Stage 1 and Stage 2 update at 45 ns and 55 ns, respectively. |
| 60 ns | Third input transition | `async_in` changes to 6; the two stages update at 65 ns and 75 ns. |
| 80 ns | Fourth input transition | `async_in` changes to 12; Stage 1 captures it at 85 ns. |
| 85 ns | Intermediate observation | `sync_stage1` = 12, while `sync_stage2` and `sync_out` remain 6. |
| 95 ns | Final synchronization | `sync_stage2` and `sync_out` update to 12. |

## Key Observations

- The first stage captures the asynchronous input at the next rising edge of the destination clock.
- The second stage captures the first stage output on the following rising edge.
- The output follows the second synchronizer stage.
- The observed two-stage synchronization introduces a two-clock-edge capture sequence.
