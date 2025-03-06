L0:
fmov x9, d0
mov w8, -2146435072
shl v0.8b, v0.8b, asr 3
cset w10, ne
asr w8, w8, 31
cinc x1, x9, ne
fneg s0, s0
add w0, w8, 1
orr w8, w9, w8