cbz x1, L1
L0:
cmp w2, 256
b.lo L2
mov w9, 138
str w9, [x0]
mov w0, -1
ret
L1:
sxth x0, w1
ret
L2:
mov w0, 1
strb w2, [x1]