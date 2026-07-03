# Portuguese Version:

# Computador de 8 Bits em Verilog
Este projeto consiste no design e implementação em código Verilog de um computador/processador completo de 8 bits, modelando desde a Unidade de Processamento Central (CPU) até os módulos de memória e controle.
## 🎛️ Arquitetura do Sistema
O projeto segue a arquitetura clássica de computadores, integrando todos os componentes essenciais de uma CPU à memória de forma síncrona:
           
**O Fluxo de Funcionamento do Computador de 8 Bits**
O funcionamento do sistema baseia-se em um ciclo contínuo de três etapas principais: Busca (Fetch), Decodificação (Decode) e Execução (Execute). Tudo isso acontece de forma síncrona através da interação entre a CPU e os módulos de memória.

**1. A Busca da Instrução (CPU ↔ Memória ROM)**
Tudo começa na Control Unit (Unidade de Controle), que possui um registrador interno chamado Program Counter (Contador de Programa ou PC). O PC guarda o endereço da próxima instrução a ser executada.

**A Unidade de Controle envia esse endereço de leitura para a Memória ROM.**

Como a ROM (rom_128x8_sync.v) armazena o código do programa, ela recebe esse endereço e devolve para a Unidade de Controle a Instrução correspondente (um código binário de 8 bits).

**2. A Decodificação e o Controle Interno (Control Unit → Data Path)**
Assim que a instrução de 8 bits chega na Unidade de Controle, ela é decodificada. A Control Unit descobre o que aquela instrução quer fazer (por exemplo: somar dois números, mover um dado ou pular para outra parte do código).

Com base nessa decodificação, a Unidade de Controle ativa linhas físicas de circuitos chamadas Sinais de Controle.

Esses sinais são enviados diretamente para o Data Path (Caminho de Dados). Eles funcionam como ordens que dizem para a ALU qual operação matemática realizar (Soma, Subtração, AND, OR) e quais registradores (como o reg1b.v ou acumuladores) devem abrir suas "portas" para receber ou enviar dados.

**3. A Execução e a Troca de Dados (Data Path ↔ Memória RAM)**
Com o Data Path configurado pelos sinais de controle, a instrução é finalmente executada. Se a instrução envolver o uso de variáveis ou dados temporários, entra em cena a Memória RAM (rw_96x8_sync.v):

Operação de Escrita (Store): Se o programa mandar salvar o resultado de uma conta, o Data Path envia o valor final (os dados brutos) e o endereço de destino para a Memória RAM, que armazena essa informação.

Operação de Leitura (Load): Se o programa precisar de um dado guardado na RAM para fazer uma nova conta, a CPU envia o endereço de leitura, a RAM localiza o dado e o envia diretamente de volta para os registradores do Data Path, deixando-o pronto para ser usado pela ALU.

Após a conclusão da execução, a Unidade de Controle atualiza o Program Counter (apontando para a próxima linha de código) e o ciclo recomeça instantaneamente.

# English Version: 

# 8-Bit Computer in Verilog
This project involves the design and implementation—using Verilog code—of a complete 8-bit computer/processor, modeling everything from the Central Processing Unit (CPU) to the memory and control modules.
## 🎛️ System Architecture
The project follows classic computer architecture, synchronously integrating all essential CPU components with memory:

**8-Bit Computer Operational Flow**
System operation is based on a continuous cycle of three main stages: Fetch, Decode, and Execute. This process occurs synchronously through the interaction between the CPU and the memory modules.

**1. Instruction Fetch (CPU ↔ ROM Memory)**
It all begins in the Control Unit, which contains an internal register called the Program Counter (PC). The PC holds the address of the next instruction to be executed.

**The Control Unit sends this read address to the ROM memory.**

Since the ROM (`rom_128x8_sync.v`) stores the program code, it receives the address and returns the corresponding instruction (an 8-bit binary code) to the Control Unit.

**2. Decoding and Internal Control (Control Unit → Data Path)**
Once the 8-bit instruction reaches the Control Unit, it is decoded. The Control Unit determines the instruction's intended operation (e.g., adding two numbers, moving data, or jumping to another part of the code).

Based on this decoding, the Control Unit activates physical circuit lines known as Control Signals.

These signals are sent directly to the Data Path. They function as commands telling the ALU which mathematical operation to perform (Addition, Subtraction, AND, OR) and which registers (such as reg1b.v or accumulators) should open their "gates" to receive or send data.

**3. Execution and Data Exchange (Data Path ↔ RAM)**

With the Data Path configured by the control signals, the instruction is finally executed. If the instruction involves the use of variables or temporary data, the RAM (rw_96x8_sync.v) comes into play:

Write Operation (Store): If the program instructs the system to save the result of a calculation, the Data Path sends the final value (the raw data) and the destination address to the RAM, which stores this information.

Read Operation (Load): If the program requires data stored in RAM to perform a new calculation, the CPU sends the read address; the RAM locates the data and sends it directly back to the Data Path registers, making it ready for use by the ALU.

Upon completion of the execution, the Control Unit updates the Program Counter (pointing to the next line of code), and the cycle restarts instantly.
