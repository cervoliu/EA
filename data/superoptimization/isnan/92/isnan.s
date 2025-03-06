L0:
fmov x9, d0
csinc x9, x9, x9, lt
mov w8, 2146435072
cset w10, ne
lsr w9, w10, w10
cmp w9, w8
csetm w0, hi