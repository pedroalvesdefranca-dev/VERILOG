module negative_flag (
    input [7:0] Y,
    output N
);
    wire one;

    // gerar constante 1
    not_gate c1(.c(one), .a(1'b0));

    and_gate c2(.c(N), .a(Y[7]), .b(one));
endmodule