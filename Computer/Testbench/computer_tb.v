`include "computer_completo.v"
`timescale 1ns/1ps

module computer_tb;

reg[7:0] port_in_[0:15];
reg Clk,Reset;
wire [7:0] port_out_00;

computer_completo uut(
    .port_out_00(port_out_00),
    .clk(Clk), 
    .reset(Reset),
    .port_in_00(8'h00), 
    .port_in_01(8'h00), 
    .port_in_02(8'h00), 
    .port_in_03(8'h00),
    .port_in_04(8'h00), 
    .port_in_05(8'h00), 
    .port_in_06(8'h00), 
    .port_in_07(8'h00),
    .port_in_08(8'h00), 
    .port_in_09(8'h00), 
    .port_in_10(8'h00), 
    .port_in_11(8'h00),
    .port_in_12(8'h00), 
    .port_in_13(8'h00), 
    .port_in_14(8'h00), 
    .port_in_15(8'h00)
);

always #5 Clk=~Clk;

initial begin
 $dumpfile("dump.vcd");
 $dumpvars(0,computer_tb);
 Clk = 0;
 Reset = 0; // Ativa reset 
 #15;
 Reset = 1; // Libera o sistema#
 #150;
 $stop;
end
always @(posedge Clk) begin
        if (Reset) begin // Mostra as mensagens se não estiver em Reset
            $display("[TEMPO: %0t ns] Estado: %0d | PC: %h | IR: %h | Reg A: %h", 
                     $time, 
                     uut.control_unit_inst.current_state, 
                     uut.data_path_inst.PC, 
                     uut.IR_out, 
                     uut.data_path_inst.A);
        end
end  
endmodule