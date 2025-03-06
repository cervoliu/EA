L0:
fmov x9, d0
mov w8, 2146435072
ubfiz x9, x9, 32, 31
cmp w9, w8
csetm w10, mi
cset w0, hi
orr w9, w9, w10