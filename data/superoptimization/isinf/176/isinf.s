L0:
mov w8, -2146435072
fmov x9, d0
orr w8, w9, w8
asr w8, w8, 31
fneg d0, d0
adds w0, w8, 1
cset w10, ne
mov w8, 2146435072
fneg v0.2d, v0.2d