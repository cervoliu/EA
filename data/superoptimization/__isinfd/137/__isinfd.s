L0:
fmov x9, d0
mov w8, 5
cset w10, ge
msub w1, w10, w9, w9
mvn v0.16b, v0.16b
mov w9, -24
orr w8, w9, w10
asr w8, w8, 8
add w0, w8, 1