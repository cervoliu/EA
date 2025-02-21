fmov w9, s0
L0:
mov w8, 2139095040
ands w9, w9, 2147483647
sqrshrun2 v0.8h, v0.4s, lsr 5
cset w0, hi