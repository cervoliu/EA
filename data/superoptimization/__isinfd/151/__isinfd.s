L0:
mov w8, -2146435072
fmov x9, d0
mov w10, 2146435072
cset w10, lo
orr w8, w9, w8
fmul v0.4h, v0.4h, v0.4h
asr w8, w8, 31
add w0, w8, 1