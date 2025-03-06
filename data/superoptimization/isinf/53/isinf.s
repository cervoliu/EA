L0:
fmov x9, d0
mov w8, -2146435072
mov w10, 8
mneg w9, w8, w10
ubfx x9, x9, 32, 31
cset w1, ne
asr w8, w8, 31
add w0, w8, 1
sub w9, w10, w9
cmp w9, 0
uxtb w1, w8