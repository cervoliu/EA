fmov x9, d0
ubfiz x9, x9, 32, 31
ins v0.4s[2], v0.4s[3]
adrp x10, L0
cmp w9, 8
L0:
cset w0, hi