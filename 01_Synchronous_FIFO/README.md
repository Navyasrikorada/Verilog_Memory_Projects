# 16×8 Synchronous FIFO Design using Verilog HDL

## 1. Project Overview

This project implements a **16×8 Synchronous FIFO (First In, First Out)** using Verilog Hardware Description Language (HDL).

A FIFO is a memory-based data storage architecture in which the first data written into the memory is the first data read out. It follows the First In, First Out principle, similar to a queue in computer science.

The FIFO uses a single clock signal for both read and write operations. It temporarily stores data and transfers it in the same order in which it was received.

This design uses a memory array of 16 locations, with each location capable of storing 8 bits of data. It also includes read and write pointers, a wrap bit, and status flags to indicate whether the FIFO is full or empty.

The design is implemented in Verilog HDL and verified through a dedicated testbench using AMD Xilinx Vivado.

## 2. Project Specifications

| Parameter | Description |
|---|---|
| FIFO Type | Synchronous FIFO |
| FIFO Depth | 16 locations |
| Data Width | 8 bits |
| Total Storage Capacity | 128 bits |
| Clock | Single clock |
| Read Operation | Synchronous |
| Write Operation | Synchronous |
| Reset | Active-low asynchronous |
| Read Pointer | 5 bits |
| Write Pointer | 5 bits |
| Status Flags | FULL and EMPTY |
| HDL | Verilog |

## 3. FIFO Architecture

The design consists of the following major components:

1. **Memory Array:** Stores 16 data words, each having 8 bits.
2. **Write Pointer:** Tracks the memory location where the next input data will be stored.
3. **Read Pointer:** Tracks the memory location from which the next data will be retrieved.
4. **Wrap Bit:** Identifies pointer wrap-around and helps distinguish full and empty conditions.
5. **Full Flag:** Indicates that all 16 memory locations are occupied.
6. **Empty Flag:** Indicates that the FIFO contains no valid data.

Both read and write pointers are 5 bits wide. The lower four bits select one of the 16 memory locations, while the most significant bit acts as a wrap bit.

## 4. Working Principle

### A. Write Operation

The write operation is controlled by the `wr_en` signal.

- When `wr_en = 1` and `full = 0`, the input data is written into the memory.
- The write pointer identifies the destination memory address.
- After a successful write, the write pointer increments by one.
- If the FIFO is full, further write operations are blocked.

### B. Read Operation

The read operation is controlled by the `rd_en` signal.

- When `rd_en = 1` and `empty = 0`, data is read from the memory.
- The read pointer identifies the memory location to be accessed.
- The selected data is transferred to the output.
- After a successful read, the read pointer increments by one.
- If the FIFO is empty, read operations are blocked.

### C. FIFO Data Ordering

The FIFO maintains the order of incoming data.

For example, if the following values are written:

`10 → 20 → 30 → 40`

The output data will be:

`10 → 20 → 30 → 40`

This confirms the First In, First Out principle.

## 5. Memory Organization

The memory is declared using the following Verilog statement:

```verilog
reg [7:0] mem [0:15];
```

Explanation:

- `[7:0]` represents the 8-bit data width.
- `[0:15]` represents 16 memory locations.
- Each memory location stores one 8-bit data word.

Therefore, the total storage capacity is:

**16 × 8 = 128 bits**

## 6. Read and Write Pointer Implementation

The design uses two 5-bit pointers:

```verilog
reg [4:0] wr_ptr;
reg [4:0] rd_ptr;
```

The lower four bits are used for memory addressing, and the fifth bit is used as a wrap bit.

### Wrap Bit Concept

A wrap bit is an additional pointer bit that changes its value whenever the pointer completes one full cycle through the memory locations.

For a 16-location FIFO:

- The pointer initially starts at address 0.
- It increments through addresses 0 to 15.
- After reaching address 15, it returns to address 0.
- During this transition, the wrap bit toggles.

Example:

| Pointer Value | Address | Wrap Bit |
|---|---|---|
| 00000 | 0 | 0 |
| 00001 | 1 | 0 |
| 01111 | 15 | 0 |
| 10000 | 0 | 1 |

The wrap bit helps distinguish between a full FIFO and an empty FIFO when the lower address bits are equal.

## 7. FULL and EMPTY Flag Generation

### FULL Condition

The FIFO is considered full when:

1. The lower four bits of the read and write pointers are equal.
2. The wrap bits of the two pointers are different.

Verilog implementation:

```verilog
assign full = (wr_ptr[4] != rd_ptr[4]) &&
              (wr_ptr[3:0] == rd_ptr[3:0]);
```

When all 16 memory locations are occupied, the write pointer completes one full cycle and reaches the same memory address as the read pointer, but their wrap bits differ.

### EMPTY Condition

The FIFO is empty when both the read and write pointers are equal.

Verilog implementation:

```verilog
assign empty = (wr_ptr == rd_ptr);
```

When all stored data has been read, both pointers point to the same location with the same wrap bit.

## 8. Reset Operation

The design uses an active-low asynchronous reset.

When `rst = 0`:

- The write pointer is reset to zero.
- The read pointer is reset to zero.
- The output data is reset to zero.

The memory array itself is not cleared during reset. This avoids unnecessary memory-reset logic and can help preserve memory inference during synthesis.

The read and write operations are synchronous to the clock, while the reset is asynchronous.

## 9. Testbench and Verification

A separate Verilog testbench is developed to verify the functionality of the FIFO design.

The testbench generates clock signals, applies reset, performs write and read operations, and observes the FULL and EMPTY status flags.

### Verification Scenarios

**Test Case 1: Reset Verification**

- Apply active-low reset.
- Verify that both pointers are initialized to zero.
- Verify that the EMPTY flag is asserted.

**Test Case 2: Write Operation**

- Enable the write operation.
- Write 16 different 8-bit data values into the FIFO.
- Verify that the data is stored in the correct order.

**Test Case 3: FULL Flag Verification**

- Perform 16 write operations without reading.
- Verify that the FULL flag becomes HIGH.

**Test Case 4: Read Operation**

- Enable the read operation.
- Read all 16 stored values.
- Verify that the output follows the First In, First Out order.

**Test Case 5: EMPTY Flag Verification**

- Read all stored data.
- Verify that the EMPTY flag becomes HIGH.

### Expected Simulation Results

| Verification | Expected Result |
|---|---|
| Reset | EMPTY = 1 |
| After 16 Writes | FULL = 1 |
| Read Operation | Data retrieved in FIFO order |
| After 16 Reads | EMPTY = 1 |

## 10. Tools and Technologies Used

- **Verilog HDL:** RTL design and implementation.
- **AMD Xilinx Vivado 2026.2:** Design development and behavioral simulation.
- **Vivado Simulator (XSim):** Functional verification and waveform analysis.

## 11. Key Concepts Learned

Through this project, the following digital design concepts were implemented and studied:

- FIFO memory architecture and data buffering.
- Memory array declaration and organization in Verilog.
- Sequential logic and clock-based operations.
- Read and write pointer implementation.
- Pointer increment and wrap-around mechanism.
- Wrap-bit-based FULL condition detection.
- EMPTY condition detection.
- Active-low asynchronous reset.
- RTL design and testbench development.
- Functional simulation and waveform verification.

## 12. Applications of FIFO

FIFO memory structures are commonly used in digital systems for temporary data storage and buffering.

Some important applications include:

- Processor and memory data buffering.
- Communication interfaces.
- UART and SPI data buffering.
- Data transfer between different processing blocks.
- Network packet buffering.
- Digital signal processing systems.
- Input and output data synchronization within digital architectures.

## 13. Conclusion

This project demonstrates the design and functional verification of a 16×8 Synchronous FIFO using Verilog HDL.

The implementation provides an understanding of memory organization, pointer management, wrap-bit operation, and FULL and EMPTY flag generation.

The project also strengthens practical knowledge of RTL design, sequential logic, and simulation-based verification, which are important concepts in VLSI design and digital hardware development.

---

**Project Domain:** Digital Design | Verilog HDL | RTL Design | Memory Architecture

**Author:** Navyasri Korada
