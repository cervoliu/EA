L0:
cbz x0, L1
ldrb w8, [x0]
cbz w8, L2
cmp x1, 0
mov w8, -1
cinv w0, w8, ne
L1:
ret
L2:
ngc w0, wzr