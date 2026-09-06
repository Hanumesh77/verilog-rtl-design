# ATM Controller using Verilog HDL

## Overview

This project implements an ATM (Automated Teller Machine) Controller
using Verilog HDL.

The controller manages basic ATM operations such as PIN verification,
balance checking, and cash withdrawal using sequential and control
logic.

## Features

- PIN verification
- User authentication
- Balance checking
- Cash withdrawal
- Balance update
- Transaction control
- FSM-based control logic
- Sequential RTL design
- Functional simulation
- Testbench verification

## Interface

| Signal | Description |
|---|---|
| clk | Clock |
| reset | Reset signal |
| pin | User PIN input |
| amount | Withdrawal amount |
| withdraw | Withdrawal request |
| balance | Available account balance |
| valid_pin | PIN verification status |
| cash_out | Dispensed cash |
| transaction_done | Transaction completion status |

> Update the signal names according to your actual Verilog design.

## Operation

### PIN Verification

The entered PIN is compared with the stored PIN.

If the PIN is correct, the user is allowed to proceed with the
requested transaction.

### Balance Check

The controller checks whether sufficient balance is available
for the requested withdrawal.

### Cash Withdrawal

If the PIN is valid and sufficient balance is available, the
requested amount is withdrawn and the account balance is updated.

### Transaction Completion

After completing the transaction, the controller returns to the
appropriate idle state.

## FSM States

The ATM controller uses FSM-based control logic to manage the
different stages of an ATM transaction.

Typical states include:

- IDLE
- PIN CHECK
- AUTHENTICATED
- WITHDRAW
- BALANCE UPDATE
- TRANSACTION COMPLETE

## Basic Flow

```text
       START
         ↓
    PIN Verification
      ↙       ↘
   INVALID    VALID
      ↓         ↓
    EXIT    Transaction
               ↓
         Balance Check
           ↙       ↘
     Insufficient   Sufficient
          ↓            ↓
        EXIT      Cash Withdrawal
                       ↓
                 Balance Update
                       ↓
               Transaction Done
                       ↓
                      IDLE
