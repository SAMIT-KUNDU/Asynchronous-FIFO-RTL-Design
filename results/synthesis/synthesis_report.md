# Synthesis Results

## Target Device

- **FPGA:** Xilinx Artix-7
- **Part:** `xc7a12ticsg325-1L`
- **Tool:** Xilinx Vivado

## Resource Utilization

| Resource | Utilization |
|---|---:|
| Slice LUTs | 26 |
| Slice Registers | 32 |
| LUT as Memory | 8 |
| LUT as Distributed RAM | 8 |
| Block RAM | 0 |

## Observations

The synthesis results indicate that the asynchronous FIFO is implemented using a small amount of FPGA logic resources. The FIFO storage is mapped to distributed RAM rather than Block RAM. The pointer logic, control logic, and synchronizer registers account for the remaining resource utilization.

