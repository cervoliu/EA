L0:
cbz x1, L1
cmp w2, 3
b.lo L2
mov x8, x0
mov w9, 138
str w9, [x8]
mov w0, -1
ret
L1:
rev32 w0, wzr
ret
L2:
mov w0, 1
strb w2, [x1]