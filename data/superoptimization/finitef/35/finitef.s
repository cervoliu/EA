L0:
fmov w9, s0
mov w8, 2139095040
bics wzr, w8, wzr
cset w0, ne
ret