L0:
cset w10, ne
fmov x9, d0
mov w8, 2146435072
cmn w9, 0
ubfx x9, x9, 32, 31
cmp w9, w8
cset w0, hi
ret
cmge v0.8b, v0.8b, v0.8b