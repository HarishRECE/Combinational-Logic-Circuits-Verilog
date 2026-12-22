# Combinational Logic Circuits in Verilog HDL

This repository contains RTL (Dataflow & behavioral) implementations, self-contained testbenches, and verified simulation waveforms for fundamental combinational digital logic circuits written in Verilog HDL.

## Repository Structure

```text
Combinational-Logic-Circuits-Verilog/
├── rtl/         # Verilog RTL design modules (.v)
├── tb/          # Verification testbenches (_tb.v)
└── waveforms/   # EPWave timing simulation screenshots (.jpeg,.png)
```
---

## Featured Project: 24-Operation 4-Bit ALU (`ALU_4bit`)

A behavioral 4-bit Arithmetic Logic Unit executing **24 distinct arithmetic, bitwise, shift, circular rotation, and comparison operations** selected via a 5-bit opcode (`S[4:0]`).

### Key Specifications
* **Inputs:** `A[3:0]`, `B[3:0]` (4-bit unsigned operands), `S[4:0]` (5-bit operation select)
* **Outputs:** `Y[7:0]` (8-bit result bus to prevent overflow during `4-bit × 4-bit` multiplication), `Z` (1-bit Zero status flag driven high when `Y == 0`)
* **Files:** [`rtl/ALU_4bit.v`](rtl/ALU_4bit.v) | [`tb/ALU_4bit_tb.v`](tb/ALU_4bit_tb.v) | [`waveforms/ALU_4bit_wave.png`](waveforms/ALU_4bit_wave.png)

### Waveform Verification
![24-Operation 4-Bit ALU Waveform](waveforms/ALU_4bit_wave.png)

### 24-Operation Opcode Table (`S[4:0]`)

| Opcode (`S`) | Operation | Verilog Expression | Category |
| :--- | :--- | :--- | :--- |
| `5'd0` | Addition | `A + B` | Arithmetic |
| `5'd1` | Subtraction | `A - B` | Arithmetic |
| `5'd2` | Increment A | `A + 1` | Arithmetic |
| `5'd3` | Decrement A | `A - 1` | Arithmetic |
| `5'd4` | Increment B | `B + 1` | Arithmetic |
| `5'd5` | Decrement B | `B - 1` | Arithmetic |
| `5'd6` | Multiplication | `A * B` | Arithmetic |
| `5'd7` | Bitwise AND | `A & B` | Logic |
| `5'd8` | Bitwise OR | `A \| B` | Logic |
| `5'd9` | Bitwise XOR | `A ^ B` | Logic |
| `5'd10` | Bitwise NOT A | `~A` | Logic |
| `5'd11` | Bitwise NOT B | `~B` | Logic |
| `5'd12` | Bitwise NAND | `~(A & B)` | Logic |
| `5'd13` | Bitwise NOR | `~(A \| B)` | Logic |
| `5'd14` | Bitwise XNOR | `~(A ^ B)` | Logic |
| `5'd15` | Logical Left Shift (×2) | `A * 2` | Shift |
| `5'd16` | Logical Right Shift (÷2) | `A / 2` | Shift |
| `5'd17` | Circular Rotate Right | `for`-loop bit wrap | Rotate |
| `5'd18` | Circular Rotate Left | `for`-loop bit wrap | Rotate |
| `5'd19` | Equality Check | `(A == B) ? 1 : 0` | Comparison |
| `5'd20` | Greater Than | `(A > B) ? 1 : 0` | Comparison |
| `5'd21` | Less Than | `(A < B) ? 1 : 0` | Comparison |
| `5'd22` | Clear / Zero | `0` | Constant |
| `5'd23` | Preset / Constant | `31` | Constant |
| `5'd24–31` | Default (Latch-Free) | `0` | Safety |

---

## Modules Implemented

| Circuit | RTL Design (`rtl/`) | Testbench (`tb/`) | Verification Status |
| :--- | :--- | :--- | :---: |
| **Half Adder** | `half_adder.v` | `half_adder_tb.v` | Verified |
| **Full Adder** | `full_adder.v` | `full_adder_tb.v` | Verified |
| **Half Subtractor** | `half_subtractor.v` | `half_subtractor_tb.v` | Verified |
| **Full Subtractor** | `full_subtractor.v` | `full_subtractor_tb.v` | Verified |
| **2-to-1 Multiplexer** | `mux_2to1.v` | `mux_2to1_tb.v` | Verified |
| **4-to-1 Multiplexer** | `mux_4to1.v` | `mux_4to1_tb.v` | Verified |
| **2-to-4 Decoder** | `decoder_2to4.v` | `decoder_2to4_tb.v` | Verified |
| **4-to-2 Encoder** | `encoder_4to2.v` | `encoder_4to2_tb.v` | Verified |
| **1-Bit Comparator** | `comparator_1bit.v` | `comparator_1bit_tb.v` | Verified |

## Tools & Workflow

* **Hardware Description Language:** Verilog HDL (Dataflow and behavioral Modeling)
* **Simulator:** Icarus Verilog 12.0 (EDA Playground)
* **Waveform Viewer:** EPWave

## Sample Simulation Waveforms

### Half Adder Waveform
![Half Adder Waveform](waveforms/half_adder_wave.jpeg.jpeg)

### Full Adder Waveform
![Full Adder Waveform](waveforms/full_adder_wave.jpeg.jpeg)

### 4-to-1 Multiplexer Waveform
![4-to-1 MUX Waveform](waveforms/mux_4to1_wave.jpeg.jpeg)

### 1-Bit Comparator Waveform
![1-Bit Comparator Waveform](waveforms/comparator_1bit_wave.jpeg.jpeg)



