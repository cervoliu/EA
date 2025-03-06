L0:
mov w8, 2139095040
fmov w9, s0
cmn w9, w8
cset w0, eq
ret
sqxtun v0.4h, v0.4s
fnmul d0, d0, d0