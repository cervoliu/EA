mov w8, -2146435072
asr w8, w8, 31
sqadd v1.4h, v0.4h, v0.4h
fmov x9, d0
usubw v0.8h, v0.8h, v1.8b
fmul v1.4s, v0.4s, v0.4s
add w0, w8, 1
L0: