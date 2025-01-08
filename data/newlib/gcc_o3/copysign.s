copysign:
fmov x0, d1
fmov x1, d0
lsr x0, x0, #32
ubfx x2, x1, #32, #31
and w0, w0, #0x80000000
orr w0, w2, w0
bfi x1, x0, #32, #32
fmov d0, x1
ret