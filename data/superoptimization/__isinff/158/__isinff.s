L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
cset w0, eq
ret
pmull v0.8h, v0.8b, v0.8b
fmov x1, h0