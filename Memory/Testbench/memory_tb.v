`timescale 1ns/1ps
`include "memory_complete.v"

module memory_tb;

 wire [7:0] port_out_00;
 wire [7:0] port_out_01;
 wire [7:0] port_out_02;
 wire [7:0] port_out_03;
 wire [7:0] port_out_04;
 wire [7:0] port_out_05;
 wire [7:0] port_out_06;
 wire [7:0] port_out_07;
 wire [7:0] port_out_08;
 wire [7:0] port_out_09;
 wire [7:0] port_out_10;
 wire [7:0] port_out_11;
 wire [7:0] port_out_12;
 wire [7:0] port_out_13;
 wire [7:0] port_out_14;
 wire [7:0] port_out_15;
 wire [7:0] data_out;
 reg [7:0] address;
 reg [7:0] data_in;
 reg [7:0] port_in_00;
 reg [7:0] port_in_01;
 reg [7:0] port_in_02;
 reg [7:0] port_in_03;
 reg [7:0] port_in_04;
 reg [7:0] port_in_05;
 reg [7:0] port_in_06;
 reg [7:0] port_in_07;
 reg [7:0] port_in_08;
 reg [7:0] port_in_09;
 reg [7:0] port_in_10;
 reg [7:0] port_in_11;
 reg [7:0] port_in_12;
 reg [7:0] port_in_13;
 reg [7:0] port_in_14;
 reg [7:0] port_in_15;
 reg write, clk, reset;


memory_complete inst(
    .clk(clk),
    .reset(reset),
    .write(write),
    .address(address),
    .data_in(data_in),
    .data_out(data_out),
    .port_in_00(port_in_00),
    .port_in_01(port_in_01),
    .port_in_02(port_in_02),
    .port_in_03(port_in_03),
    .port_in_04(port_in_04),
    .port_in_05(port_in_05),
    .port_in_06(port_in_06),
    .port_in_07(port_in_07),
    .port_in_08(port_in_08),
    .port_in_09(port_in_09),
    .port_in_10(port_in_10),
    .port_in_11(port_in_11),
    .port_in_12(port_in_12),
    .port_in_13(port_in_13),
    .port_in_14(port_in_14),
    .port_in_15(port_in_15),
    .port_out_00(port_out_00),
    .port_out_01(port_out_01),
    .port_out_02(port_out_02),
    .port_out_03(port_out_03),
    .port_out_04(port_out_04),
    .port_out_05(port_out_05),
    .port_out_06(port_out_06),
    .port_out_07(port_out_07),
    .port_out_08(port_out_08),
    .port_out_09(port_out_09),
    .port_out_10(port_out_10),
    .port_out_11(port_out_11),
    .port_out_12(port_out_12),
    .port_out_13(port_out_13),
    .port_out_14(port_out_14),
    .port_out_15(port_out_15)
);

always begin
   #5 clk=~clk;
end
initial begin
    
    $dumpfile("resultado.vcd"); 
    $dumpvars(0, memory_tb);
    clk=0;
    write=0;
    address=8'h00;
    data_in=8'h00;
    port_in_00 = 8'hAA; port_in_01 = 8'hB2; port_in_02 = 8'hCC; port_in_15 = 8'hFF;
    reset = 0; 
    #15;       // Mantém o reset ativo por um tempo
    reset = 1; 
    #10;
    
    $display("======= INICIO DO RELATORIO DE SIMULACAO =======");
    
    address = 8'd0;
    #10;
    $display("[%0t ns], ROM foi testada, lendo o endereco %d | data_out = %h (ESPERADO 86 )",$time,address,data_out);
    
    address = 8'd1;
    #10;

    address = 8'd128;
    data_in = 8'h5A;
    write = 1; // Ativa o modo de gravação
    #10;

    write=0;
    #10;
    $display("[%0t ns] TESTE RAM: Lendo endereco %0d | Resultado data_out = %h (Esperado: 5A)", $time, address, data_out);
    
    address = 8'hE2;
    data_in = 8'hE7;
    write = 1;
    #10; 
    write = 0;
    #10;
    $display("[%0t ns] TESTE PORT_OUT: Lendo endereco %0d | Resultado port_out_02 = %h (Esperado: E7)", $time, address, port_out_02);

    address = 8'hF1;
    data_in = 8'hB2;
    write = 0;
    #10;
    $display("[%0t ns] TESTE PORT_IN: Lendo endereco %0d | Resultado data_out = %h (Esperado: B2)", $time, address, data_out);
    
    $stop; 
end
endmodule