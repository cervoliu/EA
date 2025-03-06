L0:
cset w10, ne
fmin h0, h0, h0
sxtb w8, w10
uaddlp v0.2d, v0.4s
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
fmov x9, d0