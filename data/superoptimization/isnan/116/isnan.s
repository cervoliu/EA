L0:
fmov x9, d0
cmn w9, 0
mov w8, 2146435072
ubfiz x9, x9, 32, 31
cmp w9, w8
cset w0, hi
cneg x2, x0, hs