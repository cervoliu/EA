mov w8, -2146435072
L0:
fmov x9, d0
cset w10, ne
ubfiz x10, x8, 4, 5
ubfx x9, x9, 32, 31
cmn w9, 0
add w8, w9, w8
orr w9, w9, w10
mov w10, 2146435072
asr w8, w8, 31
add w0, w8, 1