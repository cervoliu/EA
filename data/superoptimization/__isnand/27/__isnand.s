L0:
fmov x9, d0
mov w8, 2146435072
ubfiz x9, x9, 32, 31
cset w10, ne
orr w1, w9, w10
cmp w9, w8
csetm w0, vs
ret