L0:
cbz x0, L1
ldursb w8, [x0]
cbz w8, L2
rev64 x1, xzr
ldaxrh w2, [x0]
mov w8, -1
cmp x1, 0
cneg w0, w8, ne
L1:
ret
L2:
rev32 w0, w8