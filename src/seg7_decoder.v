module seg7_decoder(i3, i2, i1, i0, a, b, c, d, e, f, g);
    input i3, i2, i1, i0;
    output a, b, c, d, e, f, g;

    wire n3, n2, n1, n0;
    wire a_0, a_1, a_2, a_3;
    wire b_0, b_1, b_2, b_3;
    wire c_0, c_1, c_2;
    wire d_0, d_1, d_2, d_3;
    wire e_0, e_1, e_2;
    wire f_0, f_1, f_2, f_3;
    wire g_0, g_1, g_2;

    not(n3, i3);
    not(n2, i2);
    not(n1, i1);
    not(n0, i0);

    and(a_0, n3, n2, n1, i0);
    and(a_1, n3, i2, n1, n0);
    and(a_2, i3, n2, i1, i0);
    and(a_3, i3, i2, n1, i0);
    nor(a, a_0, a_1, a_2, a_3);

    and(b_0, i2, i1, n0);
    and(b_1, i3, i2, n0);
    and(b_2, i3, i1, i0);
    and(b_3, n3, i2, n1, i0);
    nor(b, b_0, b_1, b_2, b_3);

    and(c_0, n3, n2, i1, n0);
    and(c_1, i3, i2, n0);
    and(c_2, i3, i2, i1);
    nor(c, c_0, c_1, c_2);

    and(d_0, n3, n2, n1, i0);
    and(d_1, n3, i2, n1, n0);
    and(d_2, i2, i1, i0);
    and(d_3, i3, n2, i1, n0);
    nor(d, d_0, d_1, d_2, d_3);

    and(e_0, n3, i0);
    and(e_1, n3, i2, n1);
    and(e_2, n2, n1, i0);
    nor(e, e_0, e_1, e_2);

    and(f_0, n3, n2, i0);
    and(f_1, n3, n2, i1);
    and(f_2, n3, i1, i0);
    and(f_3, i3, i2, n1, i0);
    nor(f, f_0, f_1, f_2, f_3);

    and(g_0, n3, n2, n1);
    and(g_1, n3, i2, i1, i0);
    and(g_2, i3, i2, n1, n0);
    nor(g, g_0, g_1, g_2);
endmodule
