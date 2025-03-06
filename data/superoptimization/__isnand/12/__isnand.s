fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
csetm w10, ne
L0:
cmp w9, w8
cset w0, hi
ret
cnt v0.8b, v0.8b
uqshrn2 v0.16b, v0.8h, lsl 1