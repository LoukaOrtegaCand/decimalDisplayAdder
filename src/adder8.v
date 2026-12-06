module adder8(carry1, a1, a2, a3, a4, a5, a6, a7, a8,
                      b1, b2, b3, b4, b5, b6, b7, b8,
                      y1, y2, y3, y4, y5, y6, y7, y8, carry2);
    input carry1;
    input a1, a2, a3, a4, a5, a6, a7, a8;
    input b1, b2, b3, b4, b5, b6, b7, b8;
    output y1, y2, y3, y4, y5, y6, y7, y8;
    output carry2;

    wire c1, c2, c3, c4, c5, c6, c7;

    full_adder fa1(carry1, a1, b1, y1, c1);
    full_adder fa2(c1, a2, b2, y2, c2);
    full_adder fa3(c2, a3, b3, y3, c3);
    full_adder fa4(c3, a4, b4, y4, c4);
    full_adder fa5(c4, a5, b5, y5, c5);
    full_adder fa6(c5, a6, b6, y6, c6);
    full_adder fa7(c6, a7, b7, y7, c7);
    full_adder fa8(c7, a8, b8, y8, carry2);
endmodule
