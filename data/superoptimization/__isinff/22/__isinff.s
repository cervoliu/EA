mov w8, -32
fmov w9, s0
subs x8, x8, 8, 12
bic w0, w9, 32
L0:
negs w0, w8
cset w0, hi