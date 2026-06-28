module dec8b (output wire [7:0] S, output wire Cout, input wire [7:0] A);
    sub8b_2comp dec (S[7:0], Cout, A[7:0], 8'b00000001);
endmodule
    