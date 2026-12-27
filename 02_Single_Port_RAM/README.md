# 02 - Single Port RAM Design using Verilog HDL

## Project Overview

This project implements an **8 × 8 Single Port RAM (Random Access Memory)** using Verilog HDL.

A Single Port RAM is a memory architecture that uses a single common port to perform both read and write operations. The operation is selected using the Write Enable (`wr_en`) signal.

The design performs synchronous read and write operations based on the rising edge of the clock.

## Design Specifications

- Memory Depth: 8 locations
- Data Width: 8 bits
- Address Width: 3 bits
- Total Memory Capacity: 64 bits
- Clock: Single clock
- Read Operation: Synchronous
- Write Operation: Synchronous
- Write Enable: Active High

## Input and Output Ports

| Signal | Direction | Description |
|---|---|---|
| clk | Input | Clock signal |
| wr_en | Input | Write enable signal |
| add[2:0] | Input | Selects memory location |
| data_in[7:0] | Input | Input data for writing |
| data_out[7:0] | Output | Output data during reading |

## Memory Architecture

The RAM is declared using the following Verilog statement:

```verilog
reg [7:0] mem [7:0];
```

This declaration represents:
- 8 memory locations.
- Each location stores 8 bits.
- A 3-bit address selects one of the 8 locations.
- Total storage capacity is 8 × 8 = 64 bits.

## Working Principle

### 1. Write Operation

When `wr_en = 1`, the RAM performs a write operation.

- The `add` signal selects the memory location.
- The `data_in` signal provides the data.
- Data is stored at the selected address on the rising edge of the clock.

Example:

```verilog
wr_en = 1'b1;
add = 3'b010;
data_in = 8'b00001111;
```

The data `00001111` is stored at memory location 2.

### 2. Read Operation

When `wr_en = 0`, the RAM performs a read operation.

- The `add` signal selects the memory location.
- The stored data is transferred to `data_out`.
- The output is updated on the rising edge of the clock.

Example:

```verilog
wr_en = 1'b0;
add = 3'b010;
```

Expected output:

```verilog
data_out = 8'b00001111;
```

## Testbench Description

The testbench verifies the read and write operations of the Single Port RAM.

### Write Test Cases

| Address | Data Written | Hexadecimal |
|---|---|---|
| 010 | 00001111 | 0F |
| 011 | 01010101 | 55 |
| 100 | 10101010 | AA |
| 000 | 01100110 | 66 |

### Read Test Cases

| Read Address | Expected Data |
|---|---|
| 010 | 00001111 (0F) |
| 011 | 01010101 (55) |
| 000 | 01100110 (66) |

## Simulation and Verification

The design was simulated using **Xilinx Vivado 2026.2**.

The testbench includes:

1. Clock generation with a 10 ns clock period.
2. Writing data into four different memory locations.
3. Reading stored data from selected addresses.
4. Observing the output through the simulation waveform.

The simulation verifies the synchronous memory read and write functionality.

## Key Concepts Learned

- Random Access Memory (RAM)
- Single Port RAM Architecture
- Memory Declaration in Verilog
- Memory Addressing
- Synchronous Read and Write Operations
- Write Enable Control
- Positive Edge Triggering
- RTL Design and Functional Verification

## Applications

- FPGA-Based Memory Systems
- Processor Memory Units
- Digital Systems
- Embedded Systems
- Buffer Storage

## Tools Used

- Verilog HDL
- Xilinx Vivado 2026.2

## Conclusion

Successfully designed and simulated an 8 × 8 Single Port RAM using Verilog HDL. This project provided practical understanding of memory organization, address selection, synchronous read and write operations, and RTL simulation.
