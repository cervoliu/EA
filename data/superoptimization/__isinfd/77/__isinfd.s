L0:
umov w9, v0.16b[12]
fmov x9, d0
smax v0.2s, v0.2s, v0.2s
fneg s0, s0
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1