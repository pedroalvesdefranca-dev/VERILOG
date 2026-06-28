module overflow_flag(input [7:0] A, B, Y, input [2:0] S, output V);
    wire nA7, nB7, nY7, nS2, nS1;
    wire v_soma, v_sub, v_ari;

    not_gate invA(.c(nA7), .a(A[7]));
    not_gate invB(.c(nB7), .a(B[7]));
    not_gate invY(.c(nY7), .a(Y[7]));
    not_gate invS2(.c(nS2), .a(S[2]));
    not_gate invS1(.c(nS1), .a(S[1]));

   
    wire s1, s2, s3, s4;
    and_gate andS1(.c(s1), .a(A[7]), .b(B[7]));
    and_gate andS2(.c(s2), .a(s1), .b(nY7));
    and_gate andS3(.c(s3), .a(nA7), .b(nB7));
    and_gate andS4(.c(s4), .a(s3), .b(Y[7]));
    or_gate orV1(.c(v_soma), .a(s2), .b(s4));


    wire sb1, sb2, sb3, sb4;
    and_gate andSB1(.c(sb1), .a(A[7]), .b(nB7));
    and_gate andSB2(.c(sb2), .a(sb1), .b(nY7));
    and_gate andSB3(.c(sb3), .a(nA7), .b(B[7]));
    and_gate andSB4(.c(sb4), .a(sb3), .b(Y[7]));
    or_gate orV2(.c(v_sub), .a(sb2), .b(sb4));

    
    wire [7:0] w_v_ari;
    mux8b sel_v(w_v_ari, {7'b0, v_soma}, {7'b0, v_sub}, S[1]);


    and_gate final_v(.c(V), .a(w_v_ari[0]), .b(nS2));
endmodule