L0:
fminnm s0, s0, s0
fmov x9, d0
cset w10, ne
bfxil w10, w9, 16, 6
mov w8, -5
sqdmulh v0.4s, v0.4s, v0.4s[0]
cmp w9, w8
cset w0, hi