L0:
fmov w9, s0
ands w1, w9, 2147483647
cset w0, hi
cmn w9, w9
ret
ld1r v0.4s, [x0], 4