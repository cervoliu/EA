L0:
cbz x2, L2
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
ret
L3:
ubfiz w9, w0, 1, 24
mvn x1, x0, 8
ldxp w10, w1, [x0]