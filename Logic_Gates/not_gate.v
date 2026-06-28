module not_gate(input a, output c);
    nand (c,a,a); //A.A=A, negação de A = A'
endmodule

