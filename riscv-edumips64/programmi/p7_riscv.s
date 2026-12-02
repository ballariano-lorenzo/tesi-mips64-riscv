; P7 - accessi misti: sd seguito da lettura di byte, halfword e word (RISC-V)
        .data
src:    .word64 0xF1F2F3F4F5F6F7F8
dst:    .space  8
        .code
        ld      x5, src(x0)
        sd      x5, dst(x0)
        lb      x10, dst(x0)       ; byte 0, con segno
        lbu     x11, dst(x0)       ; byte 0, senza segno
        lb      x12, dst+7(x0)     ; byte 7, con segno
        lh      x13, dst(x0)       ; halfword 0, con segno
        lhu     x14, dst(x0)       ; halfword 0, senza segno
        lw      x15, dst(x0)       ; word 0, con segno
        lwu     x16, dst+4(x0)     ; word 1, senza segno
        lbu     x17, dst+1(x0)     ; byte 1, senza segno
        halt
