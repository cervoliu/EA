L0:
fmov x9, d0
umlal v0.8h, v0.8b, v0.8b
mov w8, -2146435072
asr w8, w8, 31
mov w10, 2146435072
orr w8, w9, w8
add w0, w8, 1