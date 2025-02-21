facge d0, d0, d0
fmov x9, d0
frecpx d0, d0
fsub s0, s0, s0
uqshrn v0.2s, v0.2d, lsr 1
orr w8, w9, w9
adds w0, w8, 1
fminnm s0, s0, s0
movi v0.2d, -1
L0: