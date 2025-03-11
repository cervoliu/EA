L0:
bic v0.8h, 7, lsl 0
mov w8, -2146435072
fmov x9, d0
mov w10, 2146435072
sbfx w9, w9, 16, 1
asr w8, w8, 31
add w0, w8, 1
fmul v0.8h, v0.8h, v0.8h
ret
cset w10, ne
fmov x10, h0