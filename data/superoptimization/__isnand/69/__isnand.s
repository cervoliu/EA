L0:
fmov x9, d0
usubl2 v0.4s, v0.8h, v0.8h
cset w1, gt
mov w8, 2146435072
cmp w8, w8
csetm w0, hi
ret