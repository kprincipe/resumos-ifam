---
title: Sistemas Operacionais
date: 29-07-2026
---

# 1. Fundamentos
- **Peopleware**: Alto nível, usuários, pessoas que utilizam o sistema conputacional;
- **Software**: "Intérpretes";
    + Intermediário entre alto nível e baixo nível;
    + Alguns mais outros menos próximos do código de máquina;
    + Abtrações.
- **Hardware**: Baixo nível.

&emsp;O Sistema Operacional é um conjunto de programas fundamentais que atua como camada intermediária entre o hardware do computador e as aplicações do usuário. Ele simplifica o hardware, e age como um árbrito, que distribui recursos e impõe regras.

- **Drivers**: Permitem que o Sistema Operacional se comunique com dispositivos de hardware;
- **Firmware**: Software básico gravado em hardware (exemplo: BIOS/UEFI);
- **Sistem Operacional**: Gerencia recursos do sistema e fornece serviços para os programas e usuários;
- **Compiladores**: Ferramentas que traduzem o código-fonte para código de máquina ou executam instruções.

&emsp;Ao projetar um sistema operacional, três objetivos principais norteiam suas decisões de arquitetura:
- Conveniência e usabilidade;
- Eficiência;
- Capacidade de Evolução.

# 1.1 Visões do Sistema Operacional
- **Visão de Máquina Estendida (ou Virtual)**: Oferece abstrações de alto nível (arquivos, diretório)
    + Sistema Operacional é um programa que medeia o usuário e a máquina, ocultando a dificuldade do hardware
- **Visão de Gerenciamento de Recursos**
    + Programa responsável pelo gerenciamento de processos, memórias, arquivos, *input* e *output*.

# 2. Revisão sobre Memória

```
                                                (pequena/rápida)
            /\ ......... Registradores                 
           /__\                                        ^
          /    \ ....... Cache                         |
         /______\                                      | 
        /        \ ..... Memória principal             |
       /__________\                                    V
      /            \ ... Memórias secundárias   
     /______________\                            (grande/lenta)    
```

## 2.1 Tipos de memória
- Eletrônicas;
    + Registradores, cache, ssd, pendrive.
- Magnéticas;
    + HDs, disquetes.
- Ópticas;
    + CD, DVDs, BluRay.

# 3 GERÊNCIAS DO SISTEMA OPERACIONAL
- CPU (processos);
- Memórias (registradores, cache, memória principal);
- Armazenamento (arquivos);
- Dispositivos de entrada/saída (vídeo, som, teclado, mouse).

# 4 PROCESSO
&emsp;Um processo é um programa que entra em execução.
&emsp;A memória não é onde um programa é executado mas sim a área onde as instruções são armazenadas para serem executadas pelo processador.

```
| Fila de processos | --> | Novo Processo | --admissão--> | Pronto | 
```

- **Quantum**: Tempo que um processo tem para ser executado ou tempo que leva para o braço do HD chegar em uma informação.
- **PCB**: Tabela com a lista de todos os processos a serem executados, em execução e já executados.
    + Armazena contexto da CPU;
    + Estados dos processos;
    + Identidicadores dos processos pai e filhos;
    + Conteúdo dos registradores;
    + Norma de escalonamento para decidir processo com maior prioridade;

- **PID**: Process Identifier.
    + Um processo pode se dividir em vários processos (processo pai e filho);
    + O pai ganha um *PID*, enquanto que o filho tem um *PPID*.

# 4.1 Comunicação entre Processos
- **PIPE**: Comunicação direta entre processos pai e filho;
- **FIFO**: Processo comunicando com outro processo não sequenciais;
- **Filas**: Um processo comunica com vários processos simultâneamente.
