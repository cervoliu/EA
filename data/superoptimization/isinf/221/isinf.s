L0:
fmov x9, d0
mov w8, -2146435072
sbfiz x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
add w8, w9, w8
sbcs w9, w10, w9
cmp w9, 0
asr w8, w8, 31
orr w8, w9, w8
adds w0, w8, 1
ret