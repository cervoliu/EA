L0:
mov w8, 2146435072
fneg s0, s0
fmov x9, d0
sbfiz x9, x9, 32, 16
cmp w9, w8
cset w0, hi