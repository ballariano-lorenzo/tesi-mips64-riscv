add x1, x2, x3
sub x4, x5, x6
and x7, x8, x9
or x10, x11, x12
xor x13, x14, x15
sll x16, x17, x18
srl x19, x20, x21
sra x22, x23, x24
slt x25, x26, x27
sltu x28, x29, x30
addi x1, x2, -5
andi x3, x4, 255
ori x5, x6, 2047
xori x7, x8, -2048
slti x9, x10, 7
sltiu x11, x12, 9
slli x13, x14, 63
srli x15, x16, 33
srai x17, x18, 5
addw x1, x2, x3
subw x4, x5, x6
sllw x7, x8, x9
srlw x10, x11, x12
sraw x13, x14, x15
addiw x16, x17, -9
slliw x18, x19, 31
srliw x20, x21, 4
sraiw x22, x23, 7
mul x1, x2, x3
mulh x4, x5, x6
mulhsu x7, x8, x9
mulhu x10, x11, x12
div x13, x14, x15
divu x16, x17, x18
rem x19, x20, x21
remu x22, x23, x24
mulw x25, x26, x27
divw x28, x29, x30
divuw x1, x2, x3
remw x4, x5, x6
remuw x7, x8, x9
lb x1, 0(x2)
lh x3, 6(x4)
lw x5, -4(x6)
ld x9, 240(x10)
lbu x11, 1(x12)
lhu x13, 2(x14)
lwu x15, 8(x16)
sb x7, 3(x8)
sh x9, -2(x10)
sw x5, -8(x6)
sd x9, 240(x10)
lui x1, 0x12345
auipc x2, 1
lui x3, 0xFFFFF
L1:
beq x1, x2, L2
bne x1, x2, L1
blt x3, x4, L2
bge x5, x6, L1
bltu x7, x8, L2
bgeu x9, x10, L1
L2:
jal x1, L1
jal x0, L2
jalr x1, 4(x2)
jalr x0, 0(x1)
ecall
ebreak
fence
