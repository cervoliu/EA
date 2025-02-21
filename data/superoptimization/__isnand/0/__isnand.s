__isnand:
fmov x9, d0
mov w8, #0x7ff00000 // #2146435072
cmp w9, #0x0
ubfx x9, x9, #32, #31
cset w10, ne // ne = any
orr w9, w9, w10
cmp w9, w8
cset w0, hi // hi = pmore
ret