raddhn v0.4h, v0.4s, v0.4s
fmov x9, d0
mov w8, 2146435072
ubfiz x9, x9, 32, 31
cmp w9, w8
L0:
cset w0, hi