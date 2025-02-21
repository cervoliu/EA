L0:
cbz x0, L1
ldursb w8, [x0]
ldxrh wzr, [x0]
ubfiz w0, w8, 16, 5
cbz w8, L2
cmp x1, 0
mov w8, -1
cneg w0, w8, ne
L1:
L2: