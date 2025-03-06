L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 8
cset w10, ne
orr w9, w9, w10
usubw2 v0.2d, v0.2d, v0.4s
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
ext v1.16b, v1.16b, v1.16b, 1
sbcs w10, w10, w8