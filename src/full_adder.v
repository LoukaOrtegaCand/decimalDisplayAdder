module full_adder(carry1, x1, x2, y1, carry2);
    input carry1, x1, x2;
    output y1, carry2;
    wire na, nb, nc, nd, ne;
    xor(na, x1, x2);
    xor(y1, na, carry1);

    and(nb, x1, x2);
    and(nc, x1, carry1);
    and(nd, x2, carry1);

    or(ne, nb, nc);
    or(carry2, nd, ne);
endmodule
