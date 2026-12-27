# 16×8 Dual Port RAM Design using Verilog HDL

## 1. Project Overview

This project implements a **16×8 Dual Port RAM (Random Access Memory)** using Verilog Hardware Description Language (HDL).

A Dual Port RAM is a memory architecture that allows two independent ports to access a common memory array. Each port has its own address inputs, data inputs, data outputs, and write enable control signals.

Unlike Single Port RAM, which uses one access port for both reading and writing, Dual Port RAM provides two separate access interfaces. This allows both ports to perform memory operations during the same clock cycle.

In this project, a synchronous Dual Port RAM is designed with 16 memory locations, where each location stores 8 bits of data.

Both ports operate using a common clock signal and support independent read and write operations.

The design is implemented and functionally verified using **Xilinx Vivado 2026.2**.

## 2. Project Objectives

The main objectives of this project are:

- To understand Dual Port RAM architecture and its working principle.
- To design a shared memory array with two independent access ports.
- To implement synchronous read and write operations.
- To perform simultaneous memory operations through both ports.
- To understand memory addressing and data storage.
- To verify RTL functionality using a Verilog testbench.
- To analyze simulation waveforms using Vivado.

## 3. Project Specifications

| Parameter | Specification |
|---|---|
| Memory Type | Dual Port RAM |
| Memory Depth | 16 locations |
| Data Width | 8 bits |
| Address Width | 4 bits |
| Total Capacity | 128 bits |
| Number of Ports | 2 |
| Clock | Common Clock |
| Read Operation | Synchronous |
| Write Operation | Synchronous |
| Write Enable | Independent for each port |
| HDL | Verilog |
| Simulation Tool | Xilinx Vivado 2026.2 |

### Memory Capacity Calculation

The memory contains 16 locations, and each location stores 8 bits.

Total memory capacity:

Memory Capacity = Number of Locations × Data Width

= 16 × 8

= **128 bits**

### Address Width Calculation

The number of address bits required is determined by:

Address Width = log₂(Number of Locations)

= log₂(16)

= **4 bits**

Therefore, a 4-bit address is sufficient to access all 16 memory locations.

The valid address range is:

`0000` to `1111` (Decimal 0 to 15).

## 4. Dual Port RAM Architecture

The design consists of a shared memory array accessed through two independent ports: Port A and Port B.

Each port has its own:

- Write Enable signal
- Address input
- Data input
- Data output

Both ports are connected to the same memory array and operate using a common clock.

### Port A Interface

| Signal | Width | Description |
|---|---:|---|
| `we_a` | 1 bit | Write enable for Port A |
| `addr_a` | 4 bits | Address input for Port A |
| `din_a` | 8 bits | Data input for Port A |
| `dout_a` | 8 bits | Data output for Port A |

### Port B Interface

| Signal | Width | Description |
|---|---:|---|
| `we_b` | 1 bit | Write enable for Port B |
| `addr_b` | 4 bits | Address input for Port B |
| `din_b` | 8 bits | Data input for Port B |
| `dout_b` | 8 bits | Data output for Port B |

### Clock Signal

`clk` is the common clock input used by both ports.

All read and write operations take place at the rising edge of the clock.

## 5. Internal Memory Organization

The memory is implemented using a Verilog register array.

```verilog
reg [7:0] mem [0:15];
```

Explanation:

- `reg` represents the memory storage elements in the RTL description.
- `[7:0]` specifies an 8-bit data word.
- `mem` is the memory array name.
- `[0:15]` represents 16 individual memory locations.

### Memory Organization Table

| Address | Memory Location | Data Width |
|---|---|---|
| 0000 | Location 0 | 8 bits |
| 0001 | Location 1 | 8 bits |
| 0010 | Location 2 | 8 bits |
| 0011 | Location 3 | 8 bits |
| 0100 | Location 4 | 8 bits |
| 0101 | Location 5 | 8 bits |
| 0110 | Location 6 | 8 bits |
| 0111 | Location 7 | 8 bits |
| 1000 | Location 8 | 8 bits |
| 1001 | Location 9 | 8 bits |
| 1010 | Location 10 | 8 bits |
| 1011 | Location 11 | 8 bits |
| 1100 | Location 12 | 8 bits |
| 1101 | Location 13 | 8 bits |
| 1110 | Location 14 | 8 bits |
| 1111 | Location 15 | 8 bits |

Each memory location can store one 8-bit data value.

## 6. Working Principle

The Dual Port RAM performs read and write operations based on the respective write enable signals.

### 6.1 Write Operation through Port A

When `we_a = 1`, Port A performs a write operation.

The input data is stored in the memory location selected by `addr_a` at the rising edge of the clock.

Verilog statement:

```verilog
if (we_a)
    mem[addr_a] <= din_a;
```

Example:

- Write Enable = 1
- Address = 0010 (Decimal 2)
- Input Data = 10101010

At the rising edge of the clock:

`mem[2] = 8'b10101010`

The data is stored in memory location 2.

### 6.2 Read Operation through Port A

When `we_a = 0`, Port A performs a read operation.

The data stored at the selected address is transferred to `dout_a` at the rising edge of the clock.

Verilog statement:

```verilog
else
    dout_a <= mem[addr_a];
```

Example:

- Write Enable = 0
- Address = 0010

If memory location 2 contains `10101010`, then:

`dout_a = 8'b10101010`

### 6.3 Write Operation through Port B

Port B performs an independent write operation using its own control signals.

Verilog statement:

```verilog
if (we_b)
    mem[addr_b] <= din_b;
```

Example:

- Write Enable = 1
- Address = 0101 (Decimal 5)
- Input Data = 01010101

At the rising edge of the clock:

`mem[5] = 8'b01010101`

### 6.4 Read Operation through Port B

When `we_b = 0`, Port B reads data from the selected memory location.

Verilog statement:

```verilog
else
    dout_b <= mem[addr_b];
```

The selected memory data is transferred to `dout_b` at the rising edge of the clock.

### 6.5 Simultaneous Operations

One of the main advantages of Dual Port RAM is that both ports can access the shared memory during the same clock cycle.

For example:

| Port A | Port B |
|---|---|
| Write Enable = 1 | Write Enable = 1 |
| Address = 3 | Address = 7 |
| Data = F0 | Data = 0F |
| Write to Location 3 | Write to Location 7 |

Both operations take place at the same rising clock edge because the ports access different memory locations.

This demonstrates simultaneous write capability.

Similarly, both ports can read from different memory locations during the same clock cycle.

## 7. Read and Write Control Logic

Each port has an independent write enable signal.

| Write Enable | Operation |
|---|---|
| 0 | Read Operation |
| 1 | Write Operation |

The operation of Port A depends on `we_a`.

The operation of Port B depends on `we_b`.

### Port Operation Combinations

| `we_a` | `we_b` | Port A | Port B |
|---|---|---|---|
| 0 | 0 | Read | Read |
| 0 | 1 | Read | Write |
| 1 | 0 | Write | Read |
| 1 | 1 | Write | Write |

This independent control allows different combinations of memory operations.

## 8. RTL Design Explanation

### Memory Declaration

```verilog
reg [7:0] mem [0:15];
```

Declares a memory array containing 16 locations, each with an 8-bit data width.

### Port A Sequential Logic

```verilog
always @(posedge clk)
begin
    if (we_a)
        mem[addr_a] <= din_a;
    else
        dout_a <= mem[addr_a];
end
```

This sequential block controls Port A.

- `posedge clk` triggers the operation at the rising edge.
- `we_a` selects between read and write operations.
- When `we_a` is HIGH, input data is stored in memory.
- When `we_a` is LOW, stored data is transferred to the output.

### Port B Sequential Logic

```verilog
always @(posedge clk)
begin
    if (we_b)
        mem[addr_b] <= din_b;
    else
        dout_b <= mem[addr_b];
end
```

This sequential block controls Port B independently.

It uses its own address, input data, write enable, and output signals.

### Use of Non-Blocking Assignment

The `<=` operator is used for sequential assignments.

Non-blocking assignments are appropriate for clock-triggered logic because updates are scheduled together at the end of the current simulation time step.

## 9. Testbench and Functional Verification

A separate Verilog testbench was developed to verify the functionality of the Dual Port RAM.

The testbench generates the clock signal and applies different input combinations to both ports.

### Clock Generation

```verilog
always #5 clk = ~clk;
```

This generates a clock with:

- Time period = 10 ns
- HIGH time = 5 ns
- LOW time = 5 ns

### Test Scenarios

The following test cases were performed:

**Test Case 1: Port A Write**

Port A writes data into a selected memory location.

**Test Case 2: Port B Write**

Port B writes data into another memory location.

**Test Case 3: Simultaneous Write**

Both ports write different data values into different memory locations during the same clock cycle.

**Test Case 4: Simultaneous Read**

Both ports read data from their selected memory locations during the same clock cycle.

**Test Case 5: Data Verification**

The output values are checked against the previously stored memory data.

**Test Case 6: Uninitialized Memory Read**

Unwritten memory locations are accessed to observe the unknown output value.

## 10. Simulation Results

The RTL design was functionally simulated using Xilinx Vivado 2026.2.

The simulation waveform demonstrates:

- Clock generation and synchronization.
- Independent write operations through Port A and Port B.
- Independent address selection.
- Simultaneous write operations to different addresses.
- Simultaneous read operations.
- Correct retrieval of previously stored data.

### Port A Simulation Waveform

The Port A waveform shows the clock, write enable, address input, data input, and data output signals.

It demonstrates that data written into the selected memory locations is successfully retrieved during subsequent read operations.

![Port A Waveform](Waveforms/Port_A_Waveform.png)

### Port B Simulation Waveform

The Port B waveform demonstrates independent memory access through the second port.

The output data corresponds to the values previously stored through Port B.

![Port B Waveform](Waveforms/Port_B_Waveform.png)

### Simulation Observation

The simulation confirms that both ports can access the shared memory independently when different memory addresses are used.

**Note:** An `X` value represents unknown or uninitialized data. This occurs when a memory location is read before valid data has been written into it. The RTL does not initialize the memory contents.

## 11. Important Design Considerations

### Common Clock

Both ports use the same clock signal. Therefore, their synchronous operations are triggered by the same rising clock edge.

### Independent Access

Each port has separate control and data signals, allowing independent memory operations.

### Same-Address Access

When both ports access the same memory address simultaneously, the behavior depends on the type of access.

- Simultaneous reads from the same address can retrieve the same stored value.
- A read and write to the same address may have device-dependent behavior.
- Simultaneous writes to the same address create a write collision.

The current RTL and testbench focus on simultaneous operations at different addresses. Same-address write collision behavior is not defined or verified by this implementation.

### Memory Initialization

The memory is not initialized in the RTL design.

Therefore, reading a location before writing valid data into it can produce an unknown (`X`) value during simulation.

## 12. Key Concepts Learned

### 1. Dual Port Memory Architecture

Understood how two independent ports access a common memory array.

### 2. Memory Organization

Learned how memory depth and data width determine total storage capacity.

### 3. Memory Addressing

Implemented 4-bit addressing to access 16 individual memory locations.

### 4. Synchronous Logic

Used positive-edge-triggered sequential blocks for memory operations.

### 5. Read and Write Operations

Implemented independent read and write functionality through two ports.

### 6. Non-Blocking Assignments

Used non-blocking assignments in sequential logic to model clock-triggered updates.

### 7. Functional Verification

Verified the RTL implementation using a testbench and behavioral simulation waveforms.

### 8. RTL Schematic Analysis

Examined the elaborated design schematic generated by Vivado to understand the inferred memory and associated logic.

## 13. Applications

Dual Port RAM is commonly used in:

- FPGA-based digital systems.
- Processor memory subsystems.
- Data buffering architectures.
- Digital Signal Processing (DSP).
- Communication systems.
- High-speed data transfer systems.
- Systems requiring independent memory access.

## 14. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | RTL Design |
| Xilinx Vivado 2026.2 | Design and Simulation |
| Vivado Behavioral Simulator | Functional Verification |
| GitHub | Source Code Management and Documentation |

## 15. Project Directory Structure

```text
03_Dual_Port_RAM/
│
├── dual_port_ram.v
├── dual_port_ram_tb.v
├── README.md
│
└── Waveforms/
    ├── Port_A_Waveform.png
    └── Port_B_Waveform.png
```

## 16. Conclusion

Successfully designed and functionally simulated a **16×8 Dual Port RAM using Verilog HDL**.

The design provides two independent access ports to a shared memory array and supports synchronous read and write operations using a common clock.

Through this project, I gained practical experience in memory organization, address decoding concepts, synchronous sequential logic, independent memory access, and RTL functional verification.

This project strengthened my understanding of memory architectures used in FPGA and digital system design.
