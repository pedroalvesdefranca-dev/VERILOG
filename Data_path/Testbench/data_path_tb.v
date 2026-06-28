`include "data_path_completo.v"
`timescale 1ns / 1ps
module data_path_tb;
    reg[7:0] from_memory;
    reg[2:0] ALU_Sel;
    reg[1:0] Bus1_Sel,Bus2_Sel;
    reg PC_Load,PC_Inc,A_Load,B_Load,IR_Load,MAR_Load,CCR_Load,Clk,Reset;
    wire[7:0]address;
    wire[7:0]to_memory;
    wire[7:0]IR_out;
    wire[3:0]CCR_Result;

    data_path_completo uut(
        .from_memory(from_memory),
        .ALU_Sel(ALU_Sel),
        .Bus1_Sel(Bus1_Sel),
        .Bus2_Sel(Bus2_Sel),
        .PC_Load(PC_Load),
        .PC_Inc(PC_Inc),
        .A_Load(A_Load),
        .B_Load(B_Load),
        .IR_Load(IR_Load),
        .MAR_Load(MAR_Load),
        .CCR_Load(CCR_Load),
        .Clk(Clk),
        .Reset(Reset),
        .address(address),
        .to_memory(to_memory),
        .IR_out(IR_out),
        .CCR_Result(CCR_Result)
    );


always #5 Clk=~Clk;
    initial begin
        $dumpfile("resultado_simulacao_data_path.vcd"); 
        $dumpvars(0, data_path_tb);
        Clk = 0;
        Reset = 0;
        from_memory = 8'h00;
        ALU_Sel = 3'b000;
        Bus1_Sel = 2'b00;
        Bus2_Sel = 2'b00;
        IR_Load = 0; 
        MAR_Load = 0; 
        PC_Load = 0; 
        PC_Inc=0;
        A_Load = 0; 
        B_Load = 0; 
        CCR_Load = 0;

        #15;
        Bus2_Sel = 2'b10;
        #15;
        Reset=1;
        #5;

        // Carrega A com 8'hAA
        from_memory = 8'hAA; 
        A_Load = 1;
        #10; 
        A_Load = 0; 
        #1;
        $display("[%0tns], Valor do Registrador A:8'h%h Esperado(8'haa)",$time,uut.A);

        // Carrega B com 8'hBB
        from_memory = 8'hBB; 
        B_Load = 1;
        #10; 
        B_Load = 0;
        #1;
        $display("[%0tns], Valor do Registrador B:8'h%h Esperado(8'hbb)",$time,uut.B);
        
        // Carrega IR com 8'h1F 
        from_memory = 8'h1F; 
        IR_Load = 1;
        #10; 
        IR_Load = 0;
        #1;
        $display("[%0tns], Valor do Registrador IR:8'h%h Esperado(8'h1f)",$time,uut.IR_out);
        
        // Carrega PC com 8'h04 
        from_memory = 8'h04; 
        PC_Load = 1;
        #10; 
        PC_Load = 0;
        #1;
        $display("[%0tns], Valor do Registrador PC:8'h%h Esperado(8'h04)",$time,uut.PC);
        
        // Testa envio do PC (Bus1_Sel = 00) -> to_memory deve mostrar 8'h04
        Bus1_Sel = 2'b00;
        #10;
        #1;
        $display("[%0tns], Valor de to_memory: 8'h%h Esperado(Valor do registrador PC 8'h04)",$time,uut.to_memory);
        // Testa envio do Registrador A (Bus1_Sel = 01) -> to_memory deve mostrar 8'hAA
        Bus1_Sel = 2'b01;
        #10;
        $display("[%0tns], Valor de to_memory: 8'h%h Esperado(Valor do registrador A 8'hAA)",$time,uut.to_memory);

        // Testa envio do Registrador B (Bus1_Sel = 10) -> to_memory deve mostrar 8'hBB
        Bus1_Sel = 2'b10;
        #10;
        $display("[%0tns], Valor de to_memory: 8'h%h Esperado(Valor do registrador B 8'hBB)",$time,uut.to_memory);

        // Teste envio do Bus1 (Bus2_Sel = 01) -> Bus2 deve mostrar o valor atual de Bus1
        Bus2_Sel = 2'b01;
        #10;
        $display("[%0tns], Valor de Bus2: 8'h%h Esperado(8'hBB)",$time,uut.Bus2);

        // Teste da ALU
        Bus2_Sel = 2'b10;    // Bus2 recebe dados de from_memory
        from_memory = 8'h05;
        B_Load = 1;          
        #10; 
        B_Load = 0;     

        from_memory = 8'h03; 
        A_Load = 1;          
        #10; 
        A_Load = 0;    

        
        
        Bus1_Sel = 2'b01;   // MUX1 seleciona o registrador 'A'. Portanto, Bus1 = 8'h03
        Bus2_Sel = 2'b00;   // MUX2 seleciona a saída da ALU (ALU_Result) para jogar no Bus2

       
        ALU_Sel = 3'b000;   // operação soma 
        CCR_Load = 1;        // Ativa carga das flags para o registrador CCR
        #10;                 // Espera uma borda de clock para atualizar o CCR
        CCR_Load = 0;
        #1;
        
        $display("[ALU TEST - SOMA] B(5) + A(3) = %h | Flags NZVC = %b | Esperado(BUS2=08)(CCR_Result=0000)", uut.Bus2,uut.CCR_Result);
        


        
        Bus2_Sel = 2'b10;    
        from_memory = 8'h80; // Binário: 10000000 (Tem o bit 7 ativo)
        B_Load = 1;          
        #10; B_Load = 0;     

        from_memory = 8'h05; // Binário: 00000101
        A_Load = 1;          
        #10; A_Load = 0;     

        
        Bus1_Sel = 2'b01;    
        Bus2_Sel = 2'b00;    

        ALU_Sel = 3'b101;    // Configura a ALU para OR
        CCR_Load = 1;        
        #10;                 
        CCR_Load = 0;
        #1;
        $display("[ALU TEST - OR] B(80) OR A(05) = %h | Flags NZVC = %b | Esperado(Bus2=85)(CCR_Result=1000)", uut.Bus2,uut.CCR_Result);
    
        Bus2_Sel = 2'b10;      
        from_memory = 8'hE0;   
        MAR_Load = 1;          
        #10;
        MAR_Load = 0;         
        #1;
        $display("[Address-test, %0tns] Address= %h | Esperado(Address=E0)",$time,uut.address);
        #20;

        $finish;

    end
    
endmodule