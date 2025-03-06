csetm w10, mi
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
L0:
asr w8, w8, 31
fminnm h0, h0, h0
eon w9, w10, w10
shll2 v0.8h, v0.16b, lsl 8
adds w0, w8, 1