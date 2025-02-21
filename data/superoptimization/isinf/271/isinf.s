L0:
mov w10, 8
mov w8, -2146435072
asr w8, w8, 31
fmov x9, d0
ubfiz x9, x9, 32, 31
cset w10, lt
orr w8, w9, w8
bics w9, w10, w9
orr w9, w9, w10
add w0, w8, 1
add w8, w9, w8
ret
neg v0.16b, v1.16b