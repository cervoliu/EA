L0:
fmov x9, d0
mov w8, -2146435072
fmul d0, d0, d0
ubfx x9, x9, 32, 31
add w8, w9, w8
mov w10, 2146435072
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
orn w1, w10, w8