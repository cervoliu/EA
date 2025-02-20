__isinfd:
fmov x0, d0
neg w1, w0
orr w1, w1, w0
ubfx x0, x0, #32, #31
orr w1, w0, w1, lsr #31
mov w0, #0x80100000 // #-2146435072
add w0, w1, w0
mov w2, #0x7ff00000 // #2146435072
sub w1, w2, w1
orr w0, w0, w1
lsr w0, w0, #31
eor w0, w0, #0x1
ret