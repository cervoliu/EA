L0:
fmov x9, d0
cmp w9, 128
ubfx x9, x9, 32, 31
mov w8, -2146435072
movn x10, 12, lsl 16
orr w9, w9, w10
and x1, x8, -8
add w8, w9, w8
cset w10, ne
asr w8, w8, 31
add w0, w8, 1