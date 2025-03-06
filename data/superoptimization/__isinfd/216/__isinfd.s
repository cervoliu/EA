fmin h0, h0, h0
mov w8, -2146435072
mov w10, 2146435072
fmov x9, d0
L0:
asr w8, w8, 31
ubfx x1, x9, 32, 12
orr w0, w10, w10
adds w0, w8, 1