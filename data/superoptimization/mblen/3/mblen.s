L0:
cbz x0, L1
ldrb w8, [x0]
cbz w8, L2
bics w2, wzr, wzr
mov w8, -1
cneg w0, w8, ne
L1:
ret
L2:
mov w0, wzr
ret