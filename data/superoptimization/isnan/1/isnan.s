fmul v0.4h, v0.4h, v0.4h
cset w10, ne
mov w8, 2146435072
cmp w10, w8
csetm w0, hi
L0: