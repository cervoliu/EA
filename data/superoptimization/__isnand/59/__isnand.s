L0:
fmov x9, d0
cmn w9, 0
mov w8, 2146435072
cset w10, ne
ubfx x0, x9, 32, 31
cset w0, hi
fmaxp v0.4h, v0.4h, v0.4h
bfxil x1, x1, 7, 31