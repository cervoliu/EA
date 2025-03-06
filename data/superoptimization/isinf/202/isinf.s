L0:
fmov x9, d0
cmp w9, 0
mov w8, -2146435072
bfxil x9, x9, 32, 31
cset w10, ne
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret
sqxtn v0.4h, v1.4s