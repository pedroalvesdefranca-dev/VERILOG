module mux8_4to1b (output wire [7:0] F, input wire [7:0] A, B, C, D, input wire [1:0] Sel);
    wire [7:0] mux_ab, mux_cd;

    // Primeiro estágio: seleciona entre A/B e C/D
    mux8b stage1_low (mux_ab, A, B, Sel[0]);
    mux8b stage1_high(mux_cd, C, D, Sel[0]);

    // Segundo estágio: seleciona entre os resultados do primeiro estágio
    mux8b stage2_final(F, mux_ab, mux_cd, Sel[1]);
endmodule