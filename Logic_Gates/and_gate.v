module and_gate(input a, input b, output c);
    wire w1; //servindo para guardar o valor de uma variável temporariamente
    nand (w1,a,b); 
    nand (c,w1,w1); // ((A.B)')' = A.B
endmodule
