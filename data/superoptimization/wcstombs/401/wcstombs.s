L0:
cbz x2, L2
ldtr w11, [x0, 64]
mov x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
extr w10, w2, w1, 0
L3:
mov w2, w8