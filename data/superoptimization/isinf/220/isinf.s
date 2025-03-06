L0:
fmov x9, d0
cmn w9, 0
cset w10, hs
ubfx x9, x9, 32, 31
mov w8, -2146435072
fcmeq s1, s0, s0
mov w10, 2146435072
add w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret