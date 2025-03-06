L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
cset w0, eq
ret
frsqrte s0, s0