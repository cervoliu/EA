copysign:
fmov x0, d0
ubfx x2, x0, #32, #31
fmov x1, d1
lsr x1, x1, #32
and w1, w1, #0x80000000
orr w1, w2, w1
bfi x0, x1, #32, #32
fmov d0, x0
ret