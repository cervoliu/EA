L0:
fmov x9, d0
mov w8, 2146435072
cset w10, hi
sbfiz x9, x9, 32, 31
adds w9, w9, w10
smov x8, v0.8h[1]
cset w0, hi
ret