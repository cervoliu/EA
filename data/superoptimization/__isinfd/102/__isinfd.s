mov w8, -2146435072
umaxv h0, v0.8h
asr w8, w8, 31
ssubw v0.2d, v0.2d, v0.2s
sqdmlal v0.4s, v0.4h, v0.4h[3]
subs w1, w8, 3, lsl 0
L0:
add w0, w8, 1