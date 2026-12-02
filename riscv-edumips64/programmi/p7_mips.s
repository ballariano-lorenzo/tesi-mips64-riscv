; P7 - accessi misti: sd seguito da lettura di byte, halfword e word (MIPS64)
        .data
src:    .word64 0xF1F2F3F4F5F6F7F8
dst:    .space  8
        .code
        ld      r5, src(r0)
        sd      r5, dst(r0)
        lb      r10, dst(r0)       ; byte 0, con segno
        lbu     r11, dst(r0)       ; byte 0, senza segno
        lb      r12, dst+7(r0)     ; byte 7, con segno
        lh      r13, dst(r0)       ; halfword 0, con segno
        lhu     r14, dst(r0)       ; halfword 0, senza segno
        lw      r15, dst(r0)       ; word 0, con segno
        lwu     r16, dst+4(r0)     ; word 1, senza segno
        lbu     r17, dst+1(r0)     ; byte 1, senza segno
        halt
