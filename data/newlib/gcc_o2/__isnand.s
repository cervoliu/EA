__isnand:
fmov x1, d0
mov w0, #0x7ff00000 // #2146435072
neg w2, w1
orr w2, w2, w1
ubfx x1, x1, #32, #31
orr w1, w1, w2, lsr #31
sub w0, w0, w1
lsr w0, w0, #31
ret