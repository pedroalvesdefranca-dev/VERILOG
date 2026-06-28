module adder8b (output wire [7:0] S, output wire Cout, input wire [7:0] A, B);
    wire c0, c1, c2, c3, c4, c5, c6;

    // Bit 0: Meio somador (não tem Cin)
    hab f0 (S[0], c0, A[0], B[0]);

    // Bits 1 a 7: Somadores completos encadeados bit a bit
    full_adder f1 (S[1], c1, A[1], B[1], c0);
    full_adder f2 (S[2], c2, A[2], B[2], c1);
    full_adder f3 (S[3], c3, A[3], B[3], c2);
    full_adder f4 (S[4], c4, A[4], B[4], c3);
    full_adder f5 (S[5], c5, A[5], B[5], c4);
    full_adder f6 (S[6], c6, A[6], B[6], c5);
    full_adder f7 (S[7], Cout, A[7], B[7], c6);
endmodule