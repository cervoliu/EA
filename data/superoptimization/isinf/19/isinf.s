L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
sbfiz x9, x9, 32, 12
cset w10, ne
orr w8, w9, w8
add w8, w9, w8
sbc w9, w10, w9
orr w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
ret
csetm w1, vc