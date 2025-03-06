L0:
mov w8, 2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
csetm x0, ls
cmp w9, w8
cset w0, hi
ret
fabs s0, s0