`timescale 1ns/1ps
`include "reg1b.v"

module reg8a(
    output wire [7:0] Reg_Out, 
    input wire [7:0] Reg_In,   
    input wire clk, res, EN   
);
        
    wire [7:0] guardar_qn;

    // Conectando as portas com reg1b
    reg1b bit0 (.q(Reg_Out[0]), .qn(guardar_qn[0]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[0])); 
    reg1b bit1 (.q(Reg_Out[1]), .qn(guardar_qn[1]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[1]));
    reg1b bit2 (.q(Reg_Out[2]), .qn(guardar_qn[2]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[2])); 
    reg1b bit3 (.q(Reg_Out[3]), .qn(guardar_qn[3]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[3]));
    reg1b bit4 (.q(Reg_Out[4]), .qn(guardar_qn[4]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[4])); 
    reg1b bit5 (.q(Reg_Out[5]), .qn(guardar_qn[5]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[5]));
    reg1b bit6 (.q(Reg_Out[6]), .qn(guardar_qn[6]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[6])); 
    reg1b bit7 (.q(Reg_Out[7]), .qn(guardar_qn[7]), .en(EN), .Clock(clk), .Reset(res), .D(Reg_In[7]));       

endmodule