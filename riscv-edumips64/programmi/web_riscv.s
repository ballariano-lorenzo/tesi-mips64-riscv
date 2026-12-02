; EduMIPS64 Web - programma di prova RISC-V (RV64IM).
                .data
params:         .space    24          ; blocco di parametri per ecall 5: indirizzi 0, 8 e 16
format_str:     .asciiz   "%s: %d\n"  ; all'indirizzo 24
label_str:      .asciiz   "somma"     ; all'indirizzo 32

                .code
        ; Ciclo di 1000 iterazioni: guarda come cambiano x6 e x7 nella sezione Registers.
        addi    x6, x0, 1000
loop:
        addi    x6, x6, -1
        addi    x7, x7, 2
        bne     x6, x0, loop

        ; ecall 5 (printf): a7 = 5, a0 = indirizzo del blocco di parametri.
        ; Un'etichetta non e' ammessa come immediato: gli indirizzi sono numeri.
        addi    x5, x0, 24
        sd      x5, 0(x0)             ; params[0] = formato
        addi    x5, x0, 32
        sd      x5, 8(x0)             ; params[1] = stringa
        sd      x7, 16(x0)            ; params[2] = valore intero
        addi    x10, x0, 0
        addi    x17, x0, 5
        ecall

        ; Termina il programma.
        halt
