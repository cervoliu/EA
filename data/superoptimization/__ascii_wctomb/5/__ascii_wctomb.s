cbz x1, L1
L0:
cmp w2, 138
b.ls L2
mov w9, 138
mov x8, x0
mov w0, -1
str w9, [x8]
ret
L1:
rev32 w0, wzr
ret
L2:
mov w0, 1
strb w2, [x1]