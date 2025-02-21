L0:
L1:
bics w1, w0, 16
cset w0, eq
ret
eor x0, x0, 128
uxtb w0, w2