L0:
ldtrb w8, [x0]
smull x0, w8, w0
cbz x0, L1
ubfm x0, xzr, 24, 32
mov w8, -1
cmn x1, 0
cneg w0, w8, mi
L1:
L2: