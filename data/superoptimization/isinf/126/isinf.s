mov w10, 1
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
L0:
rbit v1.8b, v0.8b
orr w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
ands w9, w10, w9
ret