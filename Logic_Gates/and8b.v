module and8b (output wire [7:0] F, input wire [7:0] A, B);
    and_gate g0(.c(F[0]), .a(A[0]), .b(B[0]));
    and_gate g1(.c(F[1]), .a(A[1]), .b(B[1]));
    and_gate g2(.c(F[2]), .a(A[2]), .b(B[2]));
    and_gate g3(.c(F[3]), .a(A[3]), .b(B[3]));
    and_gate g4(.c(F[4]), .a(A[4]), .b(B[4]));
    and_gate g5(.c(F[5]), .a(A[5]), .b(B[5]));
    and_gate g6(.c(F[6]), .a(A[6]), .b(B[6]));
    and_gate g7(.c(F[7]), .a(A[7]), .b(B[7]));
endmodule