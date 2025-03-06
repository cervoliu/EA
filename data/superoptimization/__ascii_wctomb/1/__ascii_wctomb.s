L0:
cbz x1, L1
cmp w2, 256
b.lo L2
mov w9, 138
str w9, [x0]
mov w0, -1
ret
L1:
rbit w0, wzr
ret
L2:
mov w0, 1
strb w2, [x1]