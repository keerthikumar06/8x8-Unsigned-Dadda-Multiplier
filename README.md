# 8x8-Unsigned-Dadda-Multiplier

### Project Overview
A structural, gate-level Verilog implementation of an 8x8 unsigned Dadda multiplier, wrapped inside a 24-bit Multiply Accumulate (MAC) unit controlled by a 4-state FSM. The architecture focuses on high-speed arithmetic by using the Dadda reduction technique to minimize column height across systematic reduction stages.

# Implementation Details

### Combinational Multiplier
Built from primitive gates (`and`, `xor`, `or`), with 8 half adders and 48 full adder modules. It generates 64 partial `Pij = a[i]*b[j]` products, where the Dadda reduction tree reduces the column heights across 4 Dadda stages from 8 to 6 to 4 to 3 to 2. Then a final 16-bit Ripple Carry Adder computes the final product from the reduced rows.

### MAC Unit
Wraps the Dadda multiplier with input registers, a 24-bit accumulator, and a synchronous FSM so it can repeatedly compute `acc_result = acc_result + (a * b)`.

### MAC FSM States

- **IDLE:** waits for `start`. Clears `acc_result` to `0` if `clear_acc` is pulsed high.
- **LOAD:** latches external 8-bit inputs `a` and `b` into internal registers.
- **COMPUTE:** feeds registered inputs into the multiplier and adds the 16-bit product to `acc_result`.
- **DONE:** pulses `done` high for one clock cycle before returning to `IDLE`.

# Performance & Validation
The design successfully passed all structural and functional tests. This was verified using AMD's Vivado.

- **Multiplier Test Cases:**
  - Basic Functionality: `0x07 * 0x15`
  - Mid-range internal carry: `0x4B * 0x9D`
  - Edge Cases: `0xFF * 0x01`, `0xFF * 0x00`, `0x80 * 0x80`
  - Carry Heavy: `0xB6 * 0x7D`, `0xFF * 0xFF`
- **MAC Unit Test Case:**
  - Computes `(3*4) + (10*5) + (20*2) = 102`
  - Verifies `clear_acc` resetting `acc_result` to `0`.