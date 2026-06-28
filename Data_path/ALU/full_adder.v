module full_adder ( 
    output wire S,Cout,
    input wire A,B,Cin
    );

// um somador completo e formado pela juncao de dois meios somadores e uma porta or_gate

// estabelecendo fios internos
wire s1,c1,c2;

// estabelecendo o primeiro meio somador
 // ordem: saida,entrada1,entrada2
hab first (s1,c1,B,Cin);

// estabelecendo o segundo meio somador
 // ordem: saida,entrada1,entrada2
hab soma_completa (S,c2,A,s1);

// estabelecendo a saida Cout

or_gate Vai_um (.c(Cout), .a(c1),.b(c2));

endmodule


