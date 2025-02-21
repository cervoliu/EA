L0:
bics w8, w2, 7
cbz x0, L1
ldr w8, [x0]
csetm w0, eq
ret
L1:
mov w0, 1