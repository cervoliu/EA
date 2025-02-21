L0:
fmov x9, d0
cset w10, hi
mov w8, -2146435072
mov w10, 2146435072
add w9, w9, w8
asr w8, w8, 31
cmp w9, 0
fminp v0.2d, v0.2d, v0.2d
add w0, w8, 1
ret