module or_gate(input a, input b, output c);
    wire w1,w2;   //armezenam variáveis temporariamente
    nand (w1,a,a); //A'
    nand (w2,b,b); //B'
    nand (c,w1,w2); //(A'.B')' = A + B
endmodule
