L0:
fmov x9, d0
ubfx x9, x9, 32, 31
cset w10, hi
mov w8, -2146435072
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
fminp v0.4s, v0.4s, v0.4s
add w0, w8, 1
ret