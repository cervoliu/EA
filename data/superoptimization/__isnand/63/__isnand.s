fmov x9, d0
mov w8, -64
fminp v0.4h, v0.4h, v0.4h
ubfx x9, x9, 32, 32
cmp w9, w8
csetm w0, hs
L0: