L0:
fmov x9, d0
mov w8, -32
cmp w9, w8
cset w10, ne
ubfx x2, x9, 32, 31
sshll v0.2d, v0.2s, lsr 6
orr w9, w9, w10
cset w0, hi
ret