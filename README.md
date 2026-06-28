# Computador de 8 Bits em Verilog
Este projeto consiste no design e implementação em código Verilog de um computador/processador completo de 8 bits, modelando desde a Unidade de Processamento Central (CPU) até os módulos de memória e controle.
## 🎛️ Arquitetura do Sistema
O projeto segue a arquitetura clássica de computadores, integrando todos os componentes essenciais de uma CPU à memória de forma síncrona:
              ```text
 ┌────────────────────────────────────────────────────────┐
 │                      C P U                             │
 │                                                        │
 │   ┌──────────────────┐        Sinais de Controle       │
 │   │   Control Unit   │──────────────────────────────┐  │
 │   │   (Controle)     │◄──────────────┐              │  │
 │   └────────┬─────────┘  Instrução    │              │  │
 └────────────┼─────────────────────────┼──────────────┼──┘
              │                         │              │
    Endereço  │                         │              │
    de Leitura│                         │              │
              ▼                         │              ▼
 ┌──────────────────────────────────────┼─────────────────┐
 │            │                         │                 │
 │            │    ┌────────────────────┴┐                │
 │            │    │    Memória ROM      │                │
 │            │    │    (Instruções)     │                │
 │            │    └─────────────────────┘                │
 │            │                                           │
 │            ▼                                           │
 │   ┌──────────────────┐        Sinais de Controle       │
 │   │    Módulo de     │──────────────────────────────┐  │
 │   │    Memória       │◄──────────────┐              │  │
 │   └────────┬─────────┘  Dados Lidos  │              │  │
 └────────────┼─────────────────────────┼──────────────┼──┘
              │                         │              │
    Endereço  │                         │              │
    e Escrita │                         │              │
              ▼                         │              ▼
 ┌──────────────────────────────────────┼─────────────────┐
 │            │                         │                 │
 │            │    ┌────────────────────┴┐                │
 │            └───>│    Memória RAM      │                │
 │                 │    (Dados/RW)       │                │
 │                 └─────────────────────┘                │
 │                                                        │
 │                                                        │
 │   ┌──────────────────┐                                 │
 │   │    Data Path     │─────────────────────────────────┘
 │   │ (ALU/Registres)  │
 │   └──────────────────┘
 └────────────────────────────────────────────────────────┘
 * **Control Unit (Unidade de Controle):** O "cérebro" do processador. Ela decodifica as instruções vindas da memória ROM e gera os sinais de controle necessários para coordenar as ações do Data Path e das memórias.
* **Data Path (Caminho de Dados):** Contém a **ALU** (Unidade Lógica e Aritmética) para execução de operações matemáticas/lógicas e os **Registradores** essenciais para retenção temporária de dados brutos.
* **Memory Module (Módulo de Memória):**
    * **ROM (rom_128x8_sync.v):** Armazena o código/programa a ser executado (memória de instruções).
    * **RAM/RW (rw_96x8_sync.v):** Armazena os dados que o programa modifica em tempo de execução (memória de dados).             
              
