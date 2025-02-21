L0:
cbz x1, L1
ldrsh w9, [x1]
cmp w2, 256
b.lo L2
mov x8, x0
mov w0, -1
mov w9, 138
str w9, [x8]
ret
L1:
rev32 w0, w1
ret
L2:
mov w0, 1
strb w2, [x1]