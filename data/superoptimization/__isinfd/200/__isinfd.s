L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
asr w8, w8, 31
trn2 v0.2d, v0.2d, v0.2d
orr w9, w9, w10
lsrv w9, w10, w9
mov w10, 16
add x10, x9, 6, lsl 12
adds w0, w8, 1