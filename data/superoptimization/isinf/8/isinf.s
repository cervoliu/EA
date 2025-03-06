L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
bic w8, w8, 7
cset w10, ne
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
fminnm s1, s1, s0