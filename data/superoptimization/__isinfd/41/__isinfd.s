cmhs v0.4h, v0.4h, v0.4h
mov w8, -2146435072
L0:
sshr v0.4s, v0.4s, lsl 6
fmov x9, v0.2d[1]
asr w8, w8, 31
umaxv h0, v0.8h
add w0, w8, 1