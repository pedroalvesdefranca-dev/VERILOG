module zero_flag(input [7:0] Y, output Z);
    wire w1,w2,w3,w4,w5,w6,w7;

    or_gate o1(.c(w1), .a(Y[0]), .b(Y[1]));
    or_gate o2(.c(w2), .a(Y[2]), .b(Y[3]));
    or_gate o3(.c(w3), .a(Y[4]), .b(Y[5]));
    or_gate o4(.c(w4), .a(Y[6]), .b(Y[7]));

    or_gate o5(.c(w5), .a(w1), .b(w2));
    or_gate o6(.c(w6), .a(w3), .b(w4));
    or_gate o7(.c(w7), .a(w5), .b(w6));

    not_gate o8(.c(Z), .a(w7));
endmodule