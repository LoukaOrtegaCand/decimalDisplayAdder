`timescale 1ns/1ps

module tb_full_adder;

    reg carry1, x1, x2;
    wire y1, carry2;
    integer i;

    full_adder uut(.carry1(carry1), .x1(x1), .x2(x2), .y1(y1), .carry2(carry2));

    initial begin
        $dumpfile("tb_full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        $display(" c1 x1 x2 | y1 c2 ");
        $display("----------+-------");

        for (i = 0; i < 8; i = i + 1) begin
            {carry1, x1, x2} = i;
            #10;
            $display("  %b  %b  %b |  %b  %b", carry1, x1, x2, y1, carry2);
        end

        $finish;
    end

endmodule
