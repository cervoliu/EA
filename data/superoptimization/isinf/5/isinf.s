L0:
fmov x9, d0
ubfx x9, x9, 32, 31
cmp w9, 0
mov w8, -2146435072
cset w10, ne
add w8, w9, w8
sub w9, w10, w9
mov w10, 2146435072
lsrv w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
ret