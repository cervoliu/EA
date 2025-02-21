L0:
fmov w9, s0
mov w8, 1
umaddl x0, w8, w9, x8
cmp w9, w8
cset w0, eq