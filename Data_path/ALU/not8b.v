module not8b (output wire [7:0] F, input wire [7:0] A);
    not_gate g0(.a(A[0]), .c(F[0]));
    not_gate g1(.a(A[1]), .c(F[1]));
    not_gate g2(.a(A[2]), .c(F[2]));
    not_gate g3(.a(A[3]), .c(F[3]));
    not_gate g4(.a(A[4]), .c(F[4]));
    not_gate g5(.a(A[5]), .c(F[5]));
    not_gate g6(.a(A[6]), .c(F[6]));
    not_gate g7(.a(A[7]), .c(F[7]));
endmodule