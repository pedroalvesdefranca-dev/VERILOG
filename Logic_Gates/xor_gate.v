module xor_gate(input a, input b, output c);
    wire w1,w2,w3; //armazena variáveis temporariamente
    nand (w1,a,b);  //(A.B)'
    nand (w2,a,w1); //((A.B)'. A)'
    nand (w3,b,w1); //((A.B)'. B)'
    nand (c,w2,w3); //((((A.B)'. A)' . ((A.B)'. B)')' = AB' + A'B = A xor B
endmodule
