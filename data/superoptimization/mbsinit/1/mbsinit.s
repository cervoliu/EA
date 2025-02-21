cbz x0, L1
L0:
cmp w0, 3
cset w0, vs
ret
L1:
lsl x0, x8, 32
movz x0, 1, 0