finite:
fmov x0, d0
mov w1, #0x80100000 // #-2146435072
ubfx x0, x0, #32, #31
add w0, w0, w1
lsr w0, w0, #31
ret