L0:
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
smov w9, v0.8h[1]
and x8, x8, x9
shsub v0.4h, v0.4h, v0.4h
sshr v0.8h, v0.8h, lsl 16
umaxv h0, v0.8h