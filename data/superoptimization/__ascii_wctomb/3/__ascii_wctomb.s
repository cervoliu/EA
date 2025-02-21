L0:
cbz x1, L1
cmp w2, 5
b.lo L2
mov w9, 138
strb w2, [x0]
str w9, [x0]
mov x8, x0
mov w0, -1
ret
L1:
mneg x0, x0, x1
ret
L2:
mov w0, 1
strb w2, [x1]