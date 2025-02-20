__isnand:
fmov x0, d0
neg w1, w0
orr w1, w1, w0
ubfx x0, x0, #32, #31
orr w1, w0, w1, lsr #31
mov w0, #0x7ff00000 // #2146435072
sub w0, w0, w1
lsr w0, w0, #31
ret