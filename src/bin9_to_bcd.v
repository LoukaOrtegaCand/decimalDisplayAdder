module add3(a3, a2, a1, a0, s3, s2, s1, s0);
    input a3, a2, a1, a0;
    output s3, s2, s1, s0;

    wire n3, n2, n1, n0;
    wire p0, p1, q0, q1, r0, r1, r2, t0, t1, t2;

    not(n3, a3);
    not(n2, a2);
    not(n1, a1);
    not(n0, a0);

    and(p0, a2, a0);
    and(p1, a2, a1);
    or(s3, a3, p0, p1);

    and(q0, a3, a0);
    and(q1, a2, n1, n0);
    or(s2, q0, q1);

    and(r0, a3, n0);
    and(r1, n2, a1);
    and(r2, a1, a0);
    or(s1, r0, r1, r2);

    and(t0, a3, n0);
    and(t1, n3, n2, a0);
    and(t2, a2, a1, n0);
    or(s0, t0, t1, t2);
endmodule

module bin9_to_bcd(b8, b7, b6, b5, b4, b3, b2, b1, b0,
                   h2, h1, h0,
                   t3, t2, t1, t0,
                   u3, u2, u1, u0);
    input b8, b7, b6, b5, b4, b3, b2, b1, b0;
    output h2, h1, h0;
    output t3, t2, t1, t0;
    output u3, u2, u1, u0;

    supply0 gnd;

    wire x1_3, x1_2, x1_1, x1_0;
    wire x2_3, x2_2, x2_1, x2_0;
    wire x3_3, x3_2, x3_1, x3_0;
    wire x4_3, x4_2, x4_1, x4_0;
    wire x5_3, x5_2, x5_1, x5_0;
    wire x6_3, x6_2, x6_1, x6_0;
    wire y4_3, y4_2, y4_1, y4_0;
    wire y5_3, y5_2, y5_1, y5_0;
    wire y6_3, y6_2, y6_1, y6_0;

    add3 c1(gnd, b8, b7, b6, x1_3, x1_2, x1_1, x1_0);
    add3 c2(x1_2, x1_1, x1_0, b5, x2_3, x2_2, x2_1, x2_0);
    add3 c3(x2_2, x2_1, x2_0, b4, x3_3, x3_2, x3_1, x3_0);
    add3 c4(x3_2, x3_1, x3_0, b3, x4_3, x4_2, x4_1, x4_0);
    add3 c5(gnd, x1_3, x2_3, x3_3, y4_3, y4_2, y4_1, y4_0);
    add3 c6(x4_2, x4_1, x4_0, b2, x5_3, x5_2, x5_1, x5_0);
    add3 c7(y4_2, y4_1, y4_0, x4_3, y5_3, y5_2, y5_1, y5_0);
    add3 c8(x5_2, x5_1, x5_0, b1, x6_3, x6_2, x6_1, x6_0);
    add3 c9(y5_2, y5_1, y5_0, x5_3, y6_3, y6_2, y6_1, y6_0);

    buf(h2, y4_3);
    buf(h1, y5_3);
    buf(h0, y6_3);

    buf(t3, y6_2);
    buf(t2, y6_1);
    buf(t1, y6_0);
    buf(t0, x6_3);

    buf(u3, x6_2);
    buf(u2, x6_1);
    buf(u1, x6_0);
    buf(u0, b0);
endmodule
