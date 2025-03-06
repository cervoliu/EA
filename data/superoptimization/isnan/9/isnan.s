mov w8, 2146435072
fmov x9, d0
fabd d0, d0, d0
L0:
ubfx x9, x9, 32, 31
cmn w9, w8
cset w0, hs