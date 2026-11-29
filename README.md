# Mini FPGA Logic System (RTL Design)

A modular Verilog RTL project for the Digilent Arty A7-100T FPGA board. It includes combinational logic blocks, a 4-bit ALU, simulation testbenches, and a hardware top-level example.

## Features
- Basic logic gates: AND, OR, NOT, XOR
- 4:1 multiplexer
- Half adder and full adder
- 4-bit magnitude comparator
- 4-bit ALU: ADD, SUB, AND, OR, XOR, NOT, greater-than, equality
- Verilog testbenches

## Tools
- Verilog HDL
- AMD/Xilinx Vivado
- Digilent Arty A7-100T (XC7A100TCSG324-1)

## Repository layout
- rtl/: synthesizable RTL modules
- sim/: simulation testbenches
- constraints/: board constraints starter file
- docs/: verification checklist

## ALU operation table
| SEL | Operation |
|---|---|
| 000 | A + B (carry exposed) |
| 001 | A - B |
| 010 | A AND B |
| 011 | A OR B |
| 100 | A XOR B |
| 101 | NOT A |
| 110 | A > B |
| 111 | A == B |

## Run in Vivado
1. Create an RTL project and select Arty A7-100T, or part XC7A100TCSG324-1.
2. Add .v files in rtl/ as Design Sources.
3. Add _tb.v files in sim/ as Simulation Sources.
4. Set alu_tb as simulation top and run Behavioral Simulation.
5. Run synthesis and implementation after simulation passes.

## Hardware demo
rtl/arty_a7_top.v uses SW[3:0] as operand A, fixed operand B=4'b0011, BTN[2:0] as ALU select, LED[3:0] as result, and LED[4] as carry.

## Constraints warning
constraints/arty_a7_top.xdc is a starter template, not ready for bitstream generation. Obtain the official Arty A7-100T master XDC from https://github.com/Digilent/digilent-xdc, enable only used port mappings, and verify every package pin. Do not guess pin numbers.

## Verification
Testbenches check representative operations and print PASS on success; mismatches trigger $fatal.
