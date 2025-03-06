L0:
fmov x9, d0
ubfx x9, x9, 16, 16
mov w8, -2146435072
fmul v1.2s, v0.2s, v0.2s
cset w1, ne
mov w10, 2146435072
add w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1
ret
frintm v1.2d, v0.2d