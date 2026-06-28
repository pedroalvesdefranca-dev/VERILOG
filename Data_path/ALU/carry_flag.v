module carry_select (C, sel, c_add, c_sub, c_inc, b_dec);
    output C;
    input [2:0] sel;
    input c_add, c_sub, c_inc, b_dec;

    wire n0, n1, n2;
    not_gate c1(.c(n0), .a(sel[0]));
    not_gate c2(.c(n1), .a(sel[1]));
    not_gate c3(.c(n2), .a(sel[2]));

 
    wire c_sub_inv, b_dec_inv;
    not_gate inv1(.c(c_sub_inv), .a(c_sub));
    not_gate inv2(.c(b_dec_inv), .a(b_dec));

    
    wire w_add, w_inc, w_sub, w_dec;
    wire t1, t2, t3, t4;

    and_gate a0(.c(t1), .a(n2), .b(n1));
    and_gate a1(.c(w_add), .a(t1), .b(n0));
    
    and_gate a2(.c(t2), .a(n2), .b(n1));
    and_gate a3(.c(w_inc), .a(t2), .b(sel[0]));

    and_gate a4(.c(t3), .a(n2), .b(sel[1]));
    and_gate a5(.c(w_sub), .a(t3), .b(n0));

    and_gate a6(.c(t4), .a(n2), .b(sel[1]));
    and_gate a7(.c(w_dec), .a(t4), .b(sel[0]));

 
    wire r1, r2, r3, r4, o1, o2;
    and_gate g1(.c(r1), .a(w_add), .b(c_add));
    and_gate g2(.c(r2), .a(w_inc), .b(c_inc));
    and_gate g3(.c(r3), .a(w_sub), .b(c_sub_inv));
    and_gate g4(.c(r4), .a(w_dec), .b(b_dec_inv));

    or_gate or1(.c(o1), .a(r1), .b(r2));
    or_gate or2(.c(o2), .a(r3), .b(r4));
    or_gate or3(.c(C), .a(o1), .b(o2));
endmodule