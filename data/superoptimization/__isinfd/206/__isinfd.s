cset w10, ne
cmtst v0.4s, v0.4s, v0.4s
ssubw2 v0.4s, v0.4s, v0.8h
mul w9, w10, w10
fabd d0, d0, d0
mov w8, -2146435072
orr w8, w9, w8
L0:
asr w8, w8, 31
add w0, w8, 1