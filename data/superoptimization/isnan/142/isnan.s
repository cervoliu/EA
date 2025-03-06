L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, 2146435072
cls v0.8h, v0.8h
cmp w9, w8
csetm w0, hi
ret
ushll2 v0.4s, v0.8h, lsr 0