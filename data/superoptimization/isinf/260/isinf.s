L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cmp w9, 0
cset w10, gt
orr w9, w8, w10
mov w0, 2146435072
bfxil x10, x8, 7, 6
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1