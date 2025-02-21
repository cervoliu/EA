L0:
fmov x9, d0
mov w8, -2146435072
fcmeq s1, s0, s0
cset w10, ne
ubfx x9, x9, 32, 31
add w8, w9, w8
mov w1, 2146435072
asr w8, w8, 31
sub w9, w10, w9
rbit v1.16b, v1.16b
add w0, w8, 1
ret
fmaxnmv s1, v1.4s