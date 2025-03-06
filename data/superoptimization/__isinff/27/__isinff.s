L0:
fmov w9, s0
mov w8, 2
cmn w9, w8
cset w0, eq
ret
smlsl2 v0.2d, v0.4s, v0.4s
cset w8, eq