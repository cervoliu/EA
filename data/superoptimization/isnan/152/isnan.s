L0:
fmov x9, d0
cmp w9, 10
cset w10, vc
mov w8, 2146435072
lsr w9, w9, w10
cmp w9, w8
cset w0, hi