L0:
fmov x9, d0
mov w8, -2146435072
cmn w8, 128
cset w10, gt
ubfx x9, x9, 32, 31
mneg w9, w10, w9
orr w8, w9, w8
add w8, w9, w8
orr w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
ret