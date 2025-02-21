L0:
cbz x1, L1
cmp w2, 256
b.lo L2
mov w9, 138
ldrb w2, [x1]
mov x8, x0
mov w0, -1
str w9, [x8]
ret
L1:
rev32 w0, w1
ret
L2:
mov w0, 1
strb w2, [x1]