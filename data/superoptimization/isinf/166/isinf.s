L0:
mov w10, 2146435072
fmov x9, d0
sub w9, w10, w9
orr w9, w10, w10
movn x1, 31, lsl 16
mov w8, -2146435072
asr w8, w8, 31
ubfx x9, x9, 32, 31
fneg v0.2d, v0.2d
adds w0, w8, 1