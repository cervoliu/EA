L0:
fmov x9, d0
umlsl2 v0.4s, v0.8h, v0.8h
ubfx x9, x9, 31, 31
mov w8, 2146435072
movi v0.2d, 0
cmn w9, w8
cset w0, hi
ret