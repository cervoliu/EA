L0:
cbz x1, L2
cbz x2, L3
ldrb w8, [x1]
cbz x0, L1
str w8, [x0]
L1:
cset w0, ne
ret
L2:
mov w0, wzr
ret
L3:
mov w0, -1
ret