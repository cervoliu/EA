fmov x9, d0
L0:
cmn w9, 32
mov w9, -128
cset w10, mi
cset w0, hi