L0:
fmov x9, d0
cset w10, ne
ubfx x9, x9, 32, 31
mov w8, -4
rev32 v1.8b, v0.8b
orr w9, w9, w10
bfxil w9, w10, 24, 8
asr w8, w8, 31
add w0, w8, 1
ret
fnmul h1, h0, h1