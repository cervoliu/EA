L0:
fmov x9, d0
mov w8, -2146435072
cmn w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
mov w10, 2146435072
add w0, w8, 1
ret
frintz v1.4h, v0.4h