cbz x0, L1
L0:
cmn w0, 128
cset w0, vs
ret
L1:
mov w0, 1