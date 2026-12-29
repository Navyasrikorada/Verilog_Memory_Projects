# 16×8 Register File using Verilog HDL

## 1. Project Overview

This project implements a **16×8 Register File** using Verilog HDL with Behavioral Modeling.

A Register File is a collection of registers used to temporarily store data inside a digital system or processor.

This design consists of 16 registers, each having 8 bits, with two independent read ports and one write port.

## 2. Design Specifications

| Parameter | Description |
|---|---|
| Number of Registers | 16 |
| Data Width | 8 bits |
| Address Width | 4 bits |
| Total Storage Capacity | 128 bits |
| Read Ports | 2 |
| Write Ports | 1 |
| Clock | Single Clock |
| Write Operation | Synchronous |
| Read Operation | Combinational |
| Modeling Style | Behavioral |
| Design Language | Verilog HDL |
| Simulation Tool | Xilinx Vivado 2026.2 |

## 3. Features

- 16 individually addressable registers.
- Two independent read ports.
- One synchronous write port.
- Simultaneous reading from two different registers.
- Write enable control.
- Supports overwriting previously stored data.
- All 16 registers, including R0, are writable.

## 4. Working Principle

### Write Operation

- Writing takes place at the positive edge of the clock.
- When `wr_en = 1`, input data is stored in the register selected by `wr_add`.
- When `wr_en = 0`, no write operation takes place.

### Read Operation

- The design supports two independent read ports.
- `rd_add_a` selects the register for Read Port A.
- `rd_add_b` selects the register for Read Port B.
- Both read outputs update combinationally based on their respective addresses.

## 5. Project Files

| File Name | Description |
|---|---|
| `Register_file.v` | Behavioral RTL design |
| `Register_file_tb.v` | Testbench |
| `waveform.png` | Simulation waveform |

## 6. Simulation and Verification

The design was simulated using Xilinx Vivado 2026.2.

The testbench verifies:

1. Writing data into different registers.
2. Reading data through both read ports simultaneously.
3. Reading the same register through both ports.
4. Write enable functionality.
5. Overwriting previously stored data.

### Expected Results

| Operation | Expected Data |
|---|---|
| Write R0 | 50 |
| Write R1 | 100 |
| Write R2 | 25 |
| Write R3 | 200 |
| Read R0 and R1 | 50, 100 |
| Read R2 and R3 | 25, 200 |
| Overwrite R2 | 75 |

## 7. Applications

- Processor register banks.
- CPU datapath design.
- Temporary data storage.
- Arithmetic and Logic Units (ALU).
- RISC processor architectures.

## 8. Learning Outcomes

- Understanding Register File architecture.
- Implementing synchronous write operations.
- Implementing combinational read operations.
- Understanding multiple read ports.
- Writing Verilog testbenches.
- Verifying RTL functionality through simulation waveforms.

## 9. Tools Used

- Verilog HDL
- Xilinx Vivado 2026.2

## 10. Conclusion

Successfully designed and verified a 16×8 Register File using Verilog HDL Behavioral Modeling, supporting two independent read ports and one synchronous write port.
