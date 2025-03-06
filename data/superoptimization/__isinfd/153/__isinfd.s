L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
sqshlu v0.2s, v0.2s, lsr 7
mov w10, 2146435072
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret