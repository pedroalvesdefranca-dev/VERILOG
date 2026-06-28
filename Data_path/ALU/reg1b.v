
`timescale 1ns/1ps
`include "mux2_1b.v"
`include "components_new.v"

module reg1b(
    output wire q, qn,
    input wire Clock, Reset, en, D
);
    wire s1;
	
    mux2_1b meu_mux (
        .F(s1), 
        .A(q), 
        .B(D), 
        .Sel(en)
    );

    dflipflop ff (
        .Q(q),
        .Qn(qn),
        .Clock(Clock),
        .Reset(Reset),
        .Preset(1'b1), 
        .D(s1)
    );
  
endmodule