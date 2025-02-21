cbz x1, L1
L0:
cmp w2, 256
b.lo L2
mov w9, 138
str w9, [x0]
mov w0, -1
ret
L1:
mneg x0, x0, x1
ret
L2:
strb w2, [x1]
mov w0, 1