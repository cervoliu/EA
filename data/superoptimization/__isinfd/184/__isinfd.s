L0:
mov w8, -2146435072
fmov x9, d0
add w8, w9, w8
facgt d0, d0, d0
cset w10, vc
mov w10, 2146435072
ccmn w9, 4, 1, ne
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret