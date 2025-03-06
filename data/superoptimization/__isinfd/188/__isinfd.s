L0:
mov w10, 2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
sxtb x0, w10
cset w10, ne
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
smin v0.2s, v0.2s, v0.2s
add w8, w9, w8
ret