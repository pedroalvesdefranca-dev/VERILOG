module mux2_1b(
    output wire F,
    input wire Sel,
    input wire A, B
);
    wire not_sel, andA, andB;

    not_gate n1 (.c(not_sel), .a(Sel));
    and_gate a1 (.c(andA), .a(A), .b(not_sel)); // Passa A se Sel=0
    and_gate a2 (.c(andB), .a(B), .b(Sel));     // Passa B se Sel=1
    or_gate  o1 (.c(F), .a(andA), .b(andB));
endmodule