module mux8b (output wire [7:0] F, input wire [7:0] A, B, input wire Sel);
    wire sn;
    wire [7:0] wa, wb;

    not_gate inv(.c(sn), .a(Sel));

    and_gate a0(.c(wa[0]), .a(A[0]), .b(sn));
    and_gate b0(.c(wb[0]), .a(B[0]), .b(Sel)); 
    or_gate f0(.c(F[0]), .a(wa[0]), .b(wb[0]));
    and_gate a1(.c(wa[1]), .a(A[1]), .b(sn)); 
    and_gate b1(.c(wb[1]), .a(B[1]), .b(Sel)); 
    or_gate f1(.c(F[1]), .a(wa[1]), .b(wb[1]));
    and_gate a2(.c(wa[2]), .a(A[2]), .b(sn)); 
    and_gate b2(.c(wb[2]), .a(B[2]), .b(Sel)); 
    or_gate f2(.c(F[2]), .a(wa[2]), .b(wb[2]));
    and_gate a3(.c(wa[3]), .a(A[3]), .b(sn)); 
    and_gate b3(.c(wb[3]), .a(B[3]), .b(Sel)); 
    or_gate f3(.c(F[3]), .a(wa[3]), .b(wb[3]));
    and_gate a4(.c(wa[4]), .a(A[4]), .b(sn)); 
    and_gate b4(.c(wb[4]), .a(B[4]), .b(Sel)); 
    or_gate f4(.c(F[4]), .a(wa[4]), .b(wb[4]));
    and_gate a5(.c(wa[5]), .a(A[5]), .b(sn)); 
    and_gate b5(.c(wb[5]), .a(B[5]), .b(Sel)); 
    or_gate f5(.c(F[5]), .a(wa[5]), .b(wb[5]));
    and_gate a6(.c(wa[6]), .a(A[6]), .b(sn)); 
    and_gate b6(.c(wb[6]), .a(B[6]), .b(Sel)); 
    or_gate f6(.c(F[6]), .a(wa[6]), .b(wb[6]));
    and_gate a7(.c(wa[7]), .a(A[7]), .b(sn)); 
    and_gate b7(.c(wb[7]), .a(B[7]), .b(Sel));
    or_gate f7(.c(F[7]), .a(wa[7]), .b(wb[7]));
endmodule