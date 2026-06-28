module incb8 (output wire [7:0] S, output wire Cout, input wire [7:0] A);
    adder8b somador_inc (S[7:0], Cout, A[7:0], 8'b00000001); // Valor constante para incremento
endmodule