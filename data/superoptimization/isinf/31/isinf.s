L0:
mov w8, -2146435072
cset w10, ne
fmov x9, d0
ubfx x9, x9, 32, 31
bif v0.16b, v0.16b, v0.16b
asr w8, w8, 31
add w0, w8, 1
sub w9, w10, w0
uqsub v0.8h, v0.8h, v0.8h
ret