L0:
fmov x9, d0
mov w8, -2146435072
add w8, w9, w8
cset w10, ne
adds w9, w9, w10
orr w8, w9, w8
asr w8, w8, 31
mov w10, 2146435072
add w0, w8, 1