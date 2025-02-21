L0:
mov w8, 2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
cset w10, ne
cmp w9, w8
asrv w9, w9, w10
cset w0, hi