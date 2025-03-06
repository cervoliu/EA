L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
mov w8, -2146435072
cset w10, hs
sbcs w1, w9, w8
cmn w9, 0
asr w8, w8, 31
sub w9, w10, w9
mov w1, 2146435072
add w0, w8, 1
ret