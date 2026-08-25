# Single-Port RAM using Verilog HDL

## Overview

This project implements a Single-Port RAM using Verilog HDL.

The RAM supports memory read and write operations through a
common address and data interface.

## Features

- Memory array implementation
- Read operation
- Write operation
- Address selection
- Write enable control
- Functional simulation
- Testbench verification

## Interface

| Signal | Description |
|---|---|
| clk | Clock |
| we | Write Enable |
| addr | Memory Address |
| din | Write Data |
| dout | Read Data |

## Operation

### Write

When Write Enable is asserted, input data is stored at the
selected memory address.

### Read

The data stored at the selected address is provided at the
output.

## Verification

The design was verified using a Verilog testbench by performing
write and read operations at different memory addresses.

## Tools

- Verilog HDL
- Xilinx Vivado
- XSim
- GitHub
