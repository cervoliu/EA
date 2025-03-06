fmov x9, d0
mov w10, -16
mov w8, -2
sminv h0, v0.8h
ands w1, w9, w10, lsl 12
asr w8, w8, 31
orr w9, w9, w10
add w0, w8, 1
fmaxnmp v0.4h, v0.4h, v0.4h
L0: