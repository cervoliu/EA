fmaxp v0.4h, v0.4h, v0.4h
mov w8, 16
srhadd v0.4s, v0.4s, v0.4s
L0:
cmn w8, w8
cset w0, hi