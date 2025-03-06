L0:
fmov x9, d0
mov w8, -2146435072
csetm w10, ne
fmaxp v0.2s, v0.2s, v0.2s
movn x1, 2, lsl 48
mov w10, 2146435072
orr w8, w9, w8
asr w8, w8, 31
ubfx x9, x9, 32, 31
add w0, w8, 1
ret