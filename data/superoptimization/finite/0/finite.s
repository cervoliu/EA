finite:
fmov x9, d0
mov w8, #0x80100000 // #-2146435072
ubfx x9, x9, #32, #31
add w8, w9, w8
lsr w0, w8, #31
ret