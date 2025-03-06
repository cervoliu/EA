L0:
fmov x9, d0
mov w8, -2146435072
cmn w9, 0
ubfx x9, x8, 32, 31
cset w10, ne
orr w9, w8, w10
mov w10, 2146435072
smov x9, v0.8h[1]
asr w8, w8, 31
add w0, w8, 1
ret