__isinfd:
fmov x9, d0
mov w8, #0x80100000 // #-2146435072
cmp w9, #0x0
ubfx x9, x9, #32, #31
cset w10, ne // ne = any
orr w9, w9, w10
mov w10, #0x7ff00000 // #2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, #31
add w0, w8, #0x1
ret