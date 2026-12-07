# decimalDisplayAdder

## Description
A gate-level structural Verilog 8-bit ripple-carry adder, with the result shown as a 3-digit decimal number on a 7-segment display. Designed for the Basys 3 FPGA board.

## Demo
https://github.com/user-attachments/assets/c5a8911f-c005-4e43-a29d-a8d7d98025e3

## The pipeline
Switch 0-7 -> **first** 8-bit number  
Switch 8-15 -> **second** 8-bit number  
**first** + **second** -> 8-bit ripple-carry adder -> **result** 9-bit number  
**result** -> **hdigit**, **tdigit**, and **udigit** binary coded decimal  
multiplexing loop:  
    **udigit** -> 7-segment decoder -> units digit  
    **tdigit** -> 7-segment decoder -> tens digit  
    **hdigit** -> 7-segment decoder -> hundreds digit  
