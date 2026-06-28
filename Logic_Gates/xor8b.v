module xor_8bits(
    output wire [7:0] F,
    input wire [7:0] A,B 
);
    // a porta xor de 8 bits é na verdade 8 portas xor de duas entradas 
    // atuando em paralelo
    // ordem: saida,entrada1,entrada2
    xor_gate bit0 (.c(F[0]), .a(A[0]), .b(B[0]));
    xor_gate bit1 (.c(F[1]), .a(A[1]), .b(B[1]));
    xor_gate bit2 (.c(F[2]), .a(A[2]), .b(B[2]));
    xor_gate bit3 (.c(F[3]), .a(A[3]), .b(B[3]));
    xor_gate bit4 (.c(F[4]), .a(A[4]), .b(B[4]));
    xor_gate bit5 (.c(F[5]), .a(A[5]), .b(B[5]));
    xor_gate bit6 (.c(F[6]), .a(A[6]), .b(B[6]));
    xor_gate bit7 (.c(F[7]), .a(A[7]), .b(B[7]));

endmodule