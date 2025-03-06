sxth w0, w8
mov w8, 2146435072
cmp w9, 24
sbfiz x9, x9, 32, 31
fmov x9, d0
negs w9, w9
L0:
csetm w0, hi