# 4-bit_ALU
4-Bit ALU Using Verilog HDL

Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. It performs nine different arithmetic and logical operations using separate Verilog modules and opcode-based selection through a combinational "case" statement.

The design is developed for FPGA implementation using Xilinx Vivado.

Features

The ALU supports nine operations:

Opcode| Operation| Description
0000| Addition| 4-bit addition with carry
0001| Subtraction| 4-bit subtraction with borrow
0010| AND| Bitwise AND
0011| OR| Bitwise OR
0100| XOR| Bitwise XOR
0101| NOT| Bitwise NOT of A
0110| Left Shift| Shifts A left by 1 bit
0111| Right Shift| Shifts A right by 1 bit
1000| Multiplication| 4-bit × 4-bit multiplication

Architecture

The design consists of separate Verilog modules:

- Ripple Carry Adder
- Full Subtractor
- AND Gate
- OR Gate
- XOR Gate
- NOT Gate
- Left Shift
- Right Shift
- Multiplier
- Top-Level ALU

The top-level ALU uses a 4-bit opcode to select the required operation.

Input and Output Specifications

Inputs

- "a": 4-bit input operand A
- "b": 4-bit input operand B
- "c": Carry-in / Borrow-in
- "opcode": 4-bit operation selector

Outputs

- "result": 8-bit ALU output
- "carry_borrow": Carry output for addition or borrow output for subtraction

The 8-bit result supports the complete multiplication output.

Tools Used

- Verilog HDL
- Xilinx Vivado
- FPGA Development Board

Design Approach

- Modular design using individual Verilog modules.
- Combinational logic using "always @(*)" and continuous assignments.
- Opcode-based operation selection using a "case" statement.
- 8-bit output to accommodate multiplication results.

Project Information

Domain: Digital Design / VLSI

Language: Verilog HDL

Design Type: 4-bit Arithmetic Logic Unit

Implementation Tool: Xilinx Vivado
