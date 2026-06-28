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
 
