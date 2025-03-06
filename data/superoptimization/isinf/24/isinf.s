L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
fabs d0, d0
mov w10, 2146435072
orr w2, w9, w8
adc w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret
rsubhn v1.2s, v1.2d, v0.2d