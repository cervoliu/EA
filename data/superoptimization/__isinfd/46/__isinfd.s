L0:
mov w10, 2146435072
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfiz x9, x9, 32, 8
cset w10, ne
orr w8, w9, w8
add w8, w9, w8
asr w8, w8, 31
orr w9, w9, w10
add w0, w8, 1
ret
fminnm s0, s0, s0