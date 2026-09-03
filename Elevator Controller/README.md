# Elevator Controller using Verilog HDL

## Overview

This project implements an Elevator Controller using Verilog HDL.

The controller manages elevator movement between different floors
based on floor requests using Finite State Machine (FSM) concepts.

## Features

- FSM-based controller
- Floor request handling
- Floor selection
- Up and down movement control
- Door open and close control
- Current floor tracking
- Sequential RTL design
- Functional simulation
- Testbench verification

## Interface

| Signal | Description |
|---|---|
| clk | Clock |
| reset | Reset signal |
| floor_request | Floor request input |
| current_floor | Current floor indication |
| direction | Elevator movement direction |
| door_open | Door status |

> Update the signal names in this table according to your actual Verilog design.

## Operation

### Floor Request

The elevator receives a floor request from the user.

### Request Processing

The controller compares the requested floor with the current floor
and determines the required movement direction.

### Movement Control

- If the requested floor is above the current floor, the elevator moves UP.
- If the requested floor is below the current floor, the elevator moves DOWN.
- When the elevator reaches the requested floor, movement stops.

### Door Control

After reaching the requested floor, the controller opens the elevator
door and then closes it before returning to the idle state.

## FSM States

The controller uses FSM states to control the elevator operation.

Typical states include:

- IDLE
- MOVE UP
- MOVE DOWN
- DOOR OPEN
- DOOR CLOSE

## Basic Flow

Floor Request
      ↓
Request Processing
      ↓
FSM Controller
   ↙       ↘
MOVE UP   MOVE DOWN
      ↓
Target Floor
      ↓
Door Open
      ↓
Door Close
      ↓
IDLE

## Verification

The design was verified using a Verilog testbench by applying
different floor requests and checking elevator movement,
floor tracking, direction control, and door operation.

## Tools

- Verilog
- Xilinx Vivado
- GitHub
