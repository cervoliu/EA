fmov x9, d0
csetm w10, ne
cmp w9, 0
mov w8, 2146435072
L0:
sbfiz x9, x9, 32, 31
cmp w9, w8
csetm w0, hi