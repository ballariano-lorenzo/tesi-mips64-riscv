; Stampa "Ciao da RISC-V" con ecall 5 (printf)
        .data
msg:    .asciiz "Ciao da RISC-V\n"
par:    .space  8
        .code
        addi    x5, x0, 0          ; indirizzo di msg (inizio di .data)
        sd      x5, 16(x0)         ; par si trova all'indirizzo 16
        addi    x10, x0, 16        ; a0 = indirizzo del blocco di parametri
        addi    x17, x0, 5         ; a7 = 5 (printf)
        ecall
        halt
