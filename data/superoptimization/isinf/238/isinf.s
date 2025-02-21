L0:
fmov x9, d0
cinv x10, x9, vc
mov w10, 2146435072
mov w8, -7
ubfx x0, x9, 6, 31
orr w9, w8, w10
cmn w9, 0
add w8, w9, w8
cset w10, hs
asr w8, w8, 24
add w0, w8, 1
ubfiz x8, x8, 7, 12