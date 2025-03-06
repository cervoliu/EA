csetm w10, ne
fabs d0, d0
saddw2 v0.4s, v0.4s, v0.8h
mov w8, -2146435072
L0:
rev64 v0.16b, v0.16b
fneg v0.2d, v0.2d
asr w8, w8, 31
add w0, w8, 1