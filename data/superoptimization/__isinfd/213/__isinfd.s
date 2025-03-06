L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
orr w9, w9, w10
fmaxp v0.8h, v0.8h, v0.8h
orr w8, w9, w8
sub w9, w10, w9
ubfiz x9, x9, 32, 31
asr w8, w8, 31
add w0, w8, 1
ret
fabd s0, s0, s0
fcmeq v0.4s, v0.4s, 0