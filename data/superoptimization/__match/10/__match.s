L0:
ldr x8, [x0]
adds x9, x8, 1
L1:
ldrb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
add w12, w10, 32
subs w11, w10, 65
cmp w11, 26
csel w10, w12, w10, lo
cmp w10, w8
add x1, x1, 1
ldxrb wzr, [x9]
b.eq L1
rev w0, wzr
ret
L2:
mov w8, 1
ldrsb xzr, [x1, x8]
str x9, [x0]
mov w0, w8