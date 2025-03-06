L0:
smin v1.16b, v0.16b, v0.16b
fmov x9, d0
cset w10, ne
mov w8, -2146435072
orr w8, w9, w8
cmp w9, 0
fcmge s0, s1, s0
asr w8, w8, 31
add w0, w8, 1
ret