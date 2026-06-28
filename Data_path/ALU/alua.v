`include "not8b.v"
`include "and8b.v"
`include "or8b.v"
`include "xor8b.v"
`include "not_gate.v"
`include "and_gate.v"
`include "or_gate.v"
`include "xor_gate.v" 
`include "mux8_4to1b.v"
`include "mux8b.v"
`include "carry_flag.v"
`include "overflow_flag.v"
`include "zero_flag.v"
`include "adder8b.v"
`include "sub8b_2comp.v"
`include "incb8.v"
`include "dec8b.v"
`include "hab.v"
`include "full_adder.v"
`include "negative_flag.v"

module alua (Y, Z, N, C, V, A, B, S);
    output [7:0] Y;
    output Z, C, V, N;
    input [7:0] A, B;
    input [2:0] S;

    wire [7:0] w_and, w_or, w_xor, w_not;
    wire [7:0] w_add, w_sub, w_inc, w_dec;
    wire c_add, c_sub, c_inc, b_dec;

   
    adder8b     u0(w_add, c_add, A, B);
    incb8       u1(w_inc, c_inc, A);
    sub8b_2comp u2(w_sub, c_sub, A, B);
    dec8b       u3(w_dec, b_dec, A);

    and8b       u4(w_and, A, B);
    or8b        u5(w_or,  A, B);
    xor_8bits   u6(w_xor, A, B);
    not8b       u7(w_not, A);

  
    wire [7:0] l_out, h_out;
    mux8_4to1b m1(l_out, w_add, w_inc, w_sub, w_dec, S[1:0]);
    mux8_4to1b m2(h_out, w_and, w_or, w_xor, w_not, S[1:0]);
    mux8b      m3(Y, l_out, h_out, S[2]);

 
    zero_flag     f_z(Y, Z);
    negative_flag f_n(Y, N);
    overflow_flag f_v(A, B, Y, S, V);

    
    wire c_raw, nS2;
    carry_select cf(c_raw, S, c_add, c_sub, c_inc, b_dec);
    not_gate n_s2(.c(nS2), .a(S[2]));
    and_gate f_c(.c(C), .a(c_raw), .b(nS2));

endmodule