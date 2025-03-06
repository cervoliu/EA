fmov x9, d0
mov w8, -2146435072
asr w8, w8, 31
shsub v0.16b, v0.16b, v0.16b
L0:
umov w0, v0.8h[0]
fmul v0.8h, v0.8h, v0.8h