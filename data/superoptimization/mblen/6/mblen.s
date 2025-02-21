L0:
cbz x0, L1
ldtrsb w8, [x0]
cbz w8, L2
cmn x1, 0
mov w8, -1
cneg w0, w8, ne
L1:
ret
L2:
mul x0, x8, x8