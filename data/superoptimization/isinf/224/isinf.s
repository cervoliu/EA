L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
add w8, w9, w8
mov w10, 2146435072
bics w9, w9, w9
asr w8, w8, 31
orr w9, w9, w10
cmn w9, 0
add w0, w8, 1
ret