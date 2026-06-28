`include "control_unit.v"
`include "memory_complete.v"
`include "data_path_completo.v"
module computer_completo(
    output reg [7:0] port_out_00,
	 output reg [7:0] port_out_01,
	 output reg [7:0] port_out_02,
	 output reg [7:0] port_out_03,
	 output reg [7:0] port_out_04,
	 output reg [7:0] port_out_05,
	 output reg [7:0] port_out_06,
	 output reg [7:0] port_out_07,
	 output reg [7:0] port_out_08,
	 output reg [7:0] port_out_09,
	 output reg [7:0] port_out_10,
	 output reg [7:0] port_out_11,
	 output reg [7:0] port_out_12,
	 output reg [7:0] port_out_13,
	 output reg [7:0] port_out_14,
	 output reg [7:0] port_out_15,
	 input wire [7:0] port_in_00,
	 input wire [7:0] port_in_01,
	 input wire [7:0] port_in_02,
	 input wire [7:0] port_in_03,
	 input wire [7:0] port_in_04,
	 input wire [7:0] port_in_05,
	 input wire [7:0] port_in_06,
	 input wire [7:0] port_in_07,
	 input wire [7:0] port_in_08,
	 input wire [7:0] port_in_09,
	 input wire [7:0] port_in_10,
	 input wire [7:0] port_in_11,
	 input wire [7:0] port_in_12,
	 input wire [7:0] port_in_13,
	 input wire [7:0] port_in_14,
	 input wire [7:0] port_in_15,
	 input wire clk, reset
);

wire write,IR_Load, MAR_Load, PC_Load, PC_Inc, A_Load, B_Load, CCR_Load;
wire [3:0] CCR_Result;
wire [2:0] ALU_Sel;
wire [1:0] Bus1_Sel,Bus2_Sel;
wire [7:0] IR_out,address, to_memory, from_memory;
wire [7:0] w_port_out[0:15];

data_path_completo data_path_inst(
    .address(address), 
    .to_memory(to_memory), 
    .IR_out(IR_out), 
    .CCR_Result(CCR_Result),
    .from_memory(from_memory), 
    .ALU_Sel(ALU_Sel), 
    .Bus1_Sel(Bus1_Sel), 
    .Bus2_Sel(Bus2_Sel),
    .IR_Load(IR_Load), 
    .MAR_Load(MAR_Load), 
    .PC_Load(PC_Load),
    .PC_Inc(PC_Inc), 
    .A_Load(A_Load),
    .B_Load(B_Load), 
    .CCR_Load(CCR_Load), 
    .Clk(clk), 
    .Reset(reset)
);

control_unit control_unit_inst(
    .IR(IR_out), 
    .CCR_Result(CCR_Result),
    .ALU_Sel(ALU_Sel), 
    .Bus1_Sel(Bus1_Sel), 
    .Bus2_Sel(Bus2_Sel),
    .IR_Load(IR_Load), 
    .MAR_Load(MAR_Load), 
    .PC_Load(PC_Load),
    .PC_Inc(PC_Inc), 
    .A_Load(A_Load),
    .B_Load(B_Load), 
    .CCR_Load(CCR_Load), 
    .Clk(clk), 
    .Reset(reset)
);

memory_complete memory_inst (
        .port_out_00(w_port_out[0]), 
        .port_out_01(w_port_out[1]), 
        .port_out_02(w_port_out[2]), 
        .port_out_03(w_port_out[3]),
        .port_out_04(w_port_out[4]), 
        .port_out_05(w_port_out[5]), 
        .port_out_06(w_port_out[6]), 
        .port_out_07(w_port_out[7]),
        .port_out_08(w_port_out[8]), 
        .port_out_09(w_port_out[9]), 
        .port_out_10(w_port_out[10]), 
        .port_out_11(w_port_out[11]),
        .port_out_12(w_port_out[12]), 
        .port_out_13(w_port_out[13]), 
        .port_out_14(w_port_out[14]), 
        .port_out_15(w_port_out[15]),
        .data_out(from_memory), 
        .address(address), 
        .data_in(to_memory),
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
        .write(write), 
        .clk(clk), 
        .reset(reset)
    );

    
always @(*) begin
    port_out_00 = w_port_out[0]; 
    port_out_01 = w_port_out[1]; 
    port_out_02 = w_port_out[2]; 
    port_out_03 = w_port_out[3];
    port_out_04 = w_port_out[4]; 
    port_out_05 = w_port_out[5]; 
    port_out_06 = w_port_out[6]; 
    port_out_07 = w_port_out[7];
    port_out_08 = w_port_out[8]; 
    port_out_09 = w_port_out[9]; 
    port_out_10 = w_port_out[10]; 
    port_out_11 = w_port_out[11];
    port_out_12 = w_port_out[12]; 
    port_out_13 = w_port_out[13]; 
    port_out_14 = w_port_out[14]; 
    port_out_15 = w_port_out[15];
    end
	 		
endmodule