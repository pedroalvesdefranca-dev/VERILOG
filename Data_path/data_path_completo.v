`include "alua.v"
`include "reg8a.v"
module data_path_completo 
	(output reg [7:0] address,
	 output reg [7:0] to_memory,
	 output reg [7:0] IR_out,
	 output reg [3:0] CCR_Result, 
	 input wire [7:0] from_memory,
	 input wire [2:0] ALU_Sel,
	 input wire [1:0] Bus1_Sel, Bus2_Sel,
	 input wire IR_Load, MAR_Load, PC_Load,PC_Inc, A_Load, B_Load, CCR_Load,  
     input wire Clk, Reset);
     
     reg [7:0] Bus1,PC_In,Bus2; //Reg since the value will be assigned in a procedural block
     wire [7:0] PC, MAR, A, B, ALU_Result;
     wire [3:0] ALU_NZVC;
     
     always @ (Bus1_Sel, PC, A, B) 
     	begin: MUX_BUS1
			case (Bus1_Sel)
				2'b00 : Bus1 = PC;
				2'b01 : Bus1 = A;
				2'b10 : Bus1 = B; 
				default : Bus1 = 8'hXX;
			endcase 
		end
		
	 always @ (Bus2_Sel, ALU_Result, Bus1, from_memory) 
		begin: MUX_BUS2
			case (Bus2_Sel)
				2'b00 : Bus2 = ALU_Result;
				2'b01 : Bus2 = Bus1;
				2'b10 : Bus2 = from_memory; 
				default : Bus2 = 8'hXX;
			endcase 
		end	
		
	 always @ (Bus1, MAR) 
	 	begin
			to_memory = Bus1;
			address = MAR; 
		end
	 
	 always @ (*) begin
		if (PC_Inc)
			PC_In=PC+1'b1;
		else
		 	PC_In=Bus2;
	 end		

	// instanciação dos registradores e da ULA
    wire[7:0] IR,CCR;

	alua aritmetic_inst(
		.S(ALU_Sel),
		.A(B),
		.B(Bus1),
		.Y(ALU_Result),
		//NZVC
		.C(ALU_NZVC[0]),
		.V(ALU_NZVC[1]),
		.Z(ALU_NZVC[2]),
		.N(ALU_NZVC[3])
	);

	reg8a reg_PC(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(PC),
		.Reg_In(PC_In),
		.EN(PC_Load || PC_Inc)
	);

	reg8a reg_A(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(A),
		.Reg_In(Bus2),
		.EN(A_Load)
	);
	
	reg8a reg_B(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(B),
		.Reg_In(Bus2),
		.EN(B_Load)
	);

	reg8a reg_IR(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(IR),
		.Reg_In(Bus2),
		.EN(IR_Load)
	);
	
	reg8a reg_MAR(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(MAR),
		.Reg_In(Bus2),
		.EN(MAR_Load)
	);

	reg8a reg_CCR(
		.clk(Clk),
		.res(Reset),
		.Reg_Out(CCR),
		.Reg_In({4'b0000,ALU_NZVC}),
		.EN(CCR_Load)
	);

    always@(*)begin
        IR_out=IR;
        CCR_Result[0]=CCR[0];
        CCR_Result[1]=CCR[1];
        CCR_Result[2]=CCR[2];
        CCR_Result[3]=CCR[3];
    end
endmodule