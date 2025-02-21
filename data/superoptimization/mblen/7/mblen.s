L0:
ldarb w8, [x0]
cbz x0, L1
cbz w8, L2
cmp x1, 0
mov w8, -1
cneg w0, w8, ne
L1:
ret
L2:
smull x0, w8, wzr