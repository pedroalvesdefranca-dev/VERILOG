module hab (
    output wire S, C,
    input wire A, B
);
    // Soma: A XOR B
    xor_gate g_soma(.c(S), .a(A), .b(B));
    
    // Carry: A AND B
    and_gate g_carry(.c(C), .a(A), .b(B));
endmodule