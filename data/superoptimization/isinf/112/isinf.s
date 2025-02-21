L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
ubfx x9, x9, 32, 31
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
adc w2, w10, w9
fminv s0, v0.4s
asr w8, w8, 31
add w0, w8, 1
ret
sxtl2 v0.8h, v1.16b