L0:
mov w0, 2139095040
fmov w9, s0
ngcs w9, w9
cset w0, hi
ret
sqrshrun v0.8b, v0.8h, lsr 1