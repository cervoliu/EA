L0:
fmov x9, d0
mov w8, 2146435072
addhn2 v0.16b, v0.8h, v0.8h
ngcs w8, w8
cset w0, gt
ubfiz x9, x9, 32, 31