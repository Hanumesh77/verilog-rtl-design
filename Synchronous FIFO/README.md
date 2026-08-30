# Synchronous FIFO using Verilog HDL

## Overview

This project implements a Synchronous FIFO (First-In First-Out)
using Verilog HDL.

The FIFO supports sequential data write and read operations using
a common clock and maintains the order of stored data.

## Features

- FIFO memory array implementation
- Write operation
- Read operation
- Read pointer
- Write pointer
- Full detection
- Empty detection
- Write enable control
- Read enable control
- Functional simulation
- Testbench verification

## Interface

| Signal | Description |
|---|---|
| clk | Clock |
| reset | Reset signal |
| wr_en | Write Enable |
| rd_en | Read Enable |
| din | Write Data |
| dout | Read Data |
| full | FIFO Full status |
| empty | FIFO Empty status |

## Operation

### Write

When Write Enable is asserted and the FIFO is not full, input data
is stored in the FIFO memory and the write pointer is updated.

### Read

When Read Enable is asserted and the FIFO is not empty, data is
read from the FIFO memory and the read pointer is updated.

### Full

The `full` signal indicates that the FIFO cannot accept new data.

### Empty

The `empty` signal indicates that the FIFO does not contain valid
data to be read.

## Verification

The design was verified using a Verilog testbench by performing
write and read operations and checking the FIFO full and empty
conditions.

## Tools

- Verilog
- Xilinx Vivado
- GitHub
