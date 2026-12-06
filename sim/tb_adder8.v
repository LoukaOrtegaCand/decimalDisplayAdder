`timescale 1ns/1ps
module tb_adder8;
    reg carry1;
    reg a1, a2, a3, a4, a5, a6, a7, a8;
    reg b1, b2, b3, b4, b5, b6, b7, b8;
    wire y1, y2, y3, y4, y5, y6, y7, y8;
    wire carry2;

    adder8 dut(carry1, a1, a2, a3, a4, a5, a6, a7, a8,
                       b1, b2, b3, b4, b5, b6, b7, b8,
                       y1, y2, y3, y4, y5, y6, y7, y8, carry2);

    initial begin
        $display("carry1 | a8..a1   | b8..b1   | carry2 y8..y1");

        carry1 = 0;
        {a8, a7, a6, a5, a4, a3, a2, a1} = 8'b01100100; // 100
        {b8, b7, b6, b5, b4, b3, b2, b1} = 8'b00110111; // 55
        #10 $display("  %b    | %b%b%b%b%b%b%b%b | %b%b%b%b%b%b%b%b |   %b    %b%b%b%b%b%b%b%b",
            carry1, a8,a7,a6,a5,a4,a3,a2,a1, b8,b7,b6,b5,b4,b3,b2,b1,
            carry2, y8,y7,y6,y5,y4,y3,y2,y1);

        carry1 = 1;
        {a8, a7, a6, a5, a4, a3, a2, a1} = 8'b11001000; // 200
        {b8, b7, b6, b5, b4, b3, b2, b1} = 8'b01100100; // 100
        #10 $display("  %b    | %b%b%b%b%b%b%b%b | %b%b%b%b%b%b%b%b |   %b    %b%b%b%b%b%b%b%b",
            carry1, a8,a7,a6,a5,a4,a3,a2,a1, b8,b7,b6,b5,b4,b3,b2,b1,
            carry2, y8,y7,y6,y5,y4,y3,y2,y1);

        carry1 = 1;
        {a8, a7, a6, a5, a4, a3, a2, a1} = 8'b11111111; // 255
        {b8, b7, b6, b5, b4, b3, b2, b1} = 8'b11111111; // 255
        #10 $display("  %b    | %b%b%b%b%b%b%b%b | %b%b%b%b%b%b%b%b |   %b    %b%b%b%b%b%b%b%b",
            carry1, a8,a7,a6,a5,a4,a3,a2,a1, b8,b7,b6,b5,b4,b3,b2,b1,
            carry2, y8,y7,y6,y5,y4,y3,y2,y1);

        $finish;
    end
endmodule
