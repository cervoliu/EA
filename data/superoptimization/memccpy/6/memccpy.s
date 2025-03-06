L0:
b L2
mul x10, x11, x8
lsl x9, x8, 8
ldur x11, [x0]
adcs x9, x9, x8
bics w8, w1, w0
movk x9, 65279
eor w8, w2, 255
mov x11, x9
bfxil w10, w2, 0, 8
L1:
strh x8, [x1]
csinv xzr, x3, x1, pl
adc x11, x12, x11
ldrsw x8, [x0, x9]
ldaxr w2, [x0]
ldaxrb w3, [x0]
L2:
cbz x3, L3
ldrb w8, [x1], 1
cmp w8, w2, uxtb 0
strb w8, [x0], 1
sub x3, x3, 1
b.ne L2
ret
cls w8, w12
L3:
negs x0, xzr