cbz x0, L1
cmn w1, 1
L0:
cset w0, vs
ret
L1:
mov w0, 1