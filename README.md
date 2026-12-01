
# 16x8 Synchronous FIFO Design using Verilog HDL

## Project Overview

This project implements a 16x8 Synchronous First-In-First-Out (FIFO) memory using Verilog HDL.

The design uses a common clock for read and write operations and includes read and write pointers, memory storage, a counter, and Full and Empty status flags.

## Features

- 16 memory locations
- 8-bit data width
- Synchronous read and write operations
- 4-bit read and write pointers
- Full and Empty flag generation
- FIFO data ordering
- Verilog testbench verification

## Architecture Diagram

![FIFO Architecture](Documentation/fifo_block_diagram.png)

## Design Specifications

| Parameter | Description |
|---|---|
| FIFO Depth | 16 |
| Data Width | 8 bits |
| Total Capacity | 128 bits |
| Clock | Common clock |
| Read Pointer | 4 bits |
| Write Pointer | 4 bits |
| Counter | 5 bits |

## Project Structure

```text
Synchronous-FIFO-Verilog/
|
|-- Verilog/
|   |-- synchronous_fifo.v
|
|-- Testbench/
|   |-- fifo_tb.v
|
|-- Simulation/
|   |-- fifo_waveform.png
|   |-- simulation_results.md
|
|-- Documentation/
|   |-- fifo_block_diagram.png
|
|-- README.md
```

## Tools Used

- Verilog HDL
- Xilinx Vivado 2017.4

## Verification

The FIFO testbench verifies:

1. Reset operation
2. Write operation
3. Read operation
4. Full condition
5. Empty condition
6. FIFO data ordering

## Simulation Waveform

![FIFO Simulation Waveform](Simulation/fifo_waveform.png)

## Applications

- Digital system design
- Data buffering
- Processor communication
- FPGA-based systems
- VLSI design learning

## Author

Pushpalatha Kothapalli

Electronics and Communication Engineering

## License

This project is licensed under the MIT License.
