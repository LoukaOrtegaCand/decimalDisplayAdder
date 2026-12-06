module adder_display(clk, a1, a2, a3, a4, a5, a6, a7, a8, b1, b2, b3, b4, b5, b6, b7, b8,
                     ca, cb, cc, cd, ce, cf, cg, dp, an0, an1, an2, an3);
    input clk;
    input a1, a2, a3, a4, a5, a6, a7, a8;
    input b1, b2, b3, b4, b5, b6, b7, b8;
    output ca, cb, cc, cd, ce, cf, cg, dp;
    output an0, an1, an2, an3;

    supply0 gnd;
    supply1 vcc;

    wire s1, s2, s3, s4, s5, s6, s7, s8, s9;
    wire h2, h1, h0;
    wire t3, t2, t1, t0;
    wire u3, u2, u1, u0;
    wire sel1, sel0, nsel1, nsel0;
    wire en0, en1, en2;
    wire m3, m2, m1, m0;
    wire m3_u, m3_t;
    wire m2_u, m2_t, m2_h;
    wire m1_u, m1_t, m1_h;
    wire m0_u, m0_t, m0_h;
    wire sa, sb, sc, sd, se, sf, sg;

    adder8 add(gnd, a1, a2, a3, a4, a5, a6, a7, a8,
                    b1, b2, b3, b4, b5, b6, b7, b8,
                    s1, s2, s3, s4, s5, s6, s7, s8, s9);

    bin9_to_bcd conv(s9, s8, s7, s6, s5, s4, s3, s2, s1,
                     h2, h1, h0,
                     t3, t2, t1, t0,
                     u3, u2, u1, u0);

    refresh_counter rc(clk, sel1, sel0);

    not(nsel1, sel1);
    not(nsel0, sel0);

    and(en0, nsel1, nsel0);
    and(en1, nsel1, sel0);
    and(en2, sel1, nsel0);

    and(m3_u, en0, u3);
    and(m3_t, en1, t3);
    or(m3, m3_u, m3_t);

    and(m2_u, en0, u2);
    and(m2_t, en1, t2);
    and(m2_h, en2, h2);
    or(m2, m2_u, m2_t, m2_h);

    and(m1_u, en0, u1);
    and(m1_t, en1, t1);
    and(m1_h, en2, h1);
    or(m1, m1_u, m1_t, m1_h);

    and(m0_u, en0, u0);
    and(m0_t, en1, t0);
    and(m0_h, en2, h0);
    or(m0, m0_u, m0_t, m0_h);

    seg7_decoder dec(m3, m2, m1, m0, sa, sb, sc, sd, se, sf, sg);

    not(ca, sa);
    not(cb, sb);
    not(cc, sc);
    not(cd, sd);
    not(ce, se);
    not(cf, sf);
    not(cg, sg);
    buf(dp, vcc);

    not(an0, en0);
    not(an1, en1);
    not(an2, en2);
    buf(an3, vcc);
endmodule

module refresh_counter(clk, s1, s0);
    input clk;
    output s1, s0;

    supply0 gnd;
    supply1 vcc;

    wire q0, q1, q2, q3, q4, q5, q6, q7, q8, q9, q10, q11, q12, q13, q14, q15, q16, q17;
    wire d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, d17;
    wire k2, k3, k4, k5, k6, k7, k8, k9, k10, k11, k12, k13, k14, k15, k16, k17;

    not(d0, q0);
    xor(d1, q1, q0);
    and(k2, q1, q0);
    xor(d2, q2, k2);
    and(k3, k2, q2);
    xor(d3, q3, k3);
    and(k4, k3, q3);
    xor(d4, q4, k4);
    and(k5, k4, q4);
    xor(d5, q5, k5);
    and(k6, k5, q5);
    xor(d6, q6, k6);
    and(k7, k6, q6);
    xor(d7, q7, k7);
    and(k8, k7, q7);
    xor(d8, q8, k8);
    and(k9, k8, q8);
    xor(d9, q9, k9);
    and(k10, k9, q9);
    xor(d10, q10, k10);
    and(k11, k10, q10);
    xor(d11, q11, k11);
    and(k12, k11, q11);
    xor(d12, q12, k12);
    and(k13, k12, q12);
    xor(d13, q13, k13);
    and(k14, k13, q13);
    xor(d14, q14, k14);
    and(k15, k14, q14);
    xor(d15, q15, k15);
    and(k16, k15, q15);
    xor(d16, q16, k16);
    and(k17, k16, q16);
    xor(d17, q17, k17);

    FDRE #(.INIT(1'b0)) ff0(.C(clk), .CE(vcc), .R(gnd), .D(d0), .Q(q0));
    FDRE #(.INIT(1'b0)) ff1(.C(clk), .CE(vcc), .R(gnd), .D(d1), .Q(q1));
    FDRE #(.INIT(1'b0)) ff2(.C(clk), .CE(vcc), .R(gnd), .D(d2), .Q(q2));
    FDRE #(.INIT(1'b0)) ff3(.C(clk), .CE(vcc), .R(gnd), .D(d3), .Q(q3));
    FDRE #(.INIT(1'b0)) ff4(.C(clk), .CE(vcc), .R(gnd), .D(d4), .Q(q4));
    FDRE #(.INIT(1'b0)) ff5(.C(clk), .CE(vcc), .R(gnd), .D(d5), .Q(q5));
    FDRE #(.INIT(1'b0)) ff6(.C(clk), .CE(vcc), .R(gnd), .D(d6), .Q(q6));
    FDRE #(.INIT(1'b0)) ff7(.C(clk), .CE(vcc), .R(gnd), .D(d7), .Q(q7));
    FDRE #(.INIT(1'b0)) ff8(.C(clk), .CE(vcc), .R(gnd), .D(d8), .Q(q8));
    FDRE #(.INIT(1'b0)) ff9(.C(clk), .CE(vcc), .R(gnd), .D(d9), .Q(q9));
    FDRE #(.INIT(1'b0)) ff10(.C(clk), .CE(vcc), .R(gnd), .D(d10), .Q(q10));
    FDRE #(.INIT(1'b0)) ff11(.C(clk), .CE(vcc), .R(gnd), .D(d11), .Q(q11));
    FDRE #(.INIT(1'b0)) ff12(.C(clk), .CE(vcc), .R(gnd), .D(d12), .Q(q12));
    FDRE #(.INIT(1'b0)) ff13(.C(clk), .CE(vcc), .R(gnd), .D(d13), .Q(q13));
    FDRE #(.INIT(1'b0)) ff14(.C(clk), .CE(vcc), .R(gnd), .D(d14), .Q(q14));
    FDRE #(.INIT(1'b0)) ff15(.C(clk), .CE(vcc), .R(gnd), .D(d15), .Q(q15));
    FDRE #(.INIT(1'b0)) ff16(.C(clk), .CE(vcc), .R(gnd), .D(d16), .Q(q16));
    FDRE #(.INIT(1'b0)) ff17(.C(clk), .CE(vcc), .R(gnd), .D(d17), .Q(q17));

    buf(s1, q17);
    buf(s0, q16);
endmodule
