L0:
fmov x9, d0
frsqrte s0, s0
fminp v0.2s, v0.2s, v0.2s
mov w8, -2146435072
mov w10, 2146435072
asr w8, w8, 31
add w0, w8, 1
add w8, w9, w8
ret