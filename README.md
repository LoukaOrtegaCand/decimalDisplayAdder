# decimalDisplayAdder

## Description
A gate-level structural Verilog 8-bit ripple-carry adder, with the result shown as a 3-digit decimal number on a 7-segment display. Designed for the Basys 3 FPGA board.

The whole design is purely structural: every module, including the binary-to-BCD converter and the 18-bit display refresh counter, is built only from Verilog gate primitives (`and`, `or`, `nor`, `not`, `xor`, `buf`) and Xilinx `FDRE` flip-flops. There are no `always` blocks and no `assign` statements.

## Demo
https://github.com/user-attachments/assets/c5a8911f-c005-4e43-a29d-a8d7d98025e3

## The pipeline
- Switches 0-7 → **first** 8-bit number (SW0 = LSB, SW7 = MSB)
- Switches 8-15 → **second** 8-bit number (SW8 = LSB, SW15 = MSB)
- **first** + **second** → 8-bit ripple-carry adder → **result** 9-bit number (max 255 + 255 = 510)
- **result** → **hdigit**, **tdigit**, and **udigit** binary-coded decimal
- Multiplexing loop:
  - **udigit** → 7-segment decoder → units digit
  - **tdigit** → 7-segment decoder → tens digit
  - **hdigit** → 7-segment decoder → hundreds digit

## Build & run
Requirements:
- [openXC7](https://github.com/openXC7) toolchain (yosys, nextpnr-xilinx, prjxray)
- [Icarus Verilog](https://github.com/steveicarus/iverilog) for simulation
- [openFPGALoader](https://github.com/trabucayre/openFPGALoader) to flash the board

```sh
make          # synthesize -> place -> route -> generate bitstream -> build/adder_display.bit
make sim      # run the testbenches (only full adder and 8-bit adder for now)
make flash    # flash the Basys 3
make clean    # remove the build directory
```
