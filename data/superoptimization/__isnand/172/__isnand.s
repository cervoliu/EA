L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, eq
cmp w9, w8
cset w0, hi
ret
sqshrun v0.4h, v0.4s, lsl 16
sub x9, x0, 12