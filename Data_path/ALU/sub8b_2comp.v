module sub8b_2comp (output wire [7:0] S, output wire Borrow, input wire [7:0] A, B);

    wire [7:0] B_not;
    wire [7:0] B_neg;
    wire c_dummy;

    // Estágio 1: Inverter o barramento B utilizando o módulo not8b
    not8b inv_b (B_not[7:0],  B[7:0]);

    // Estágio 2: Obter o complemento de dois somando 1 ao valor invertido
    // B_neg = B_not + 1
    adder8b gera_negativo (B_neg[7:0], c_dummy, B_not[7:0], 8'b00000001); // Valor fixo de 1 para o complemento de 2

    // Estágio 3: Realizar a soma final A + (-B)
    // S = A + B_neg
    adder8b soma_final (S[7:0], Borrow, A[7:0], B_neg[7:0]);

endmodule