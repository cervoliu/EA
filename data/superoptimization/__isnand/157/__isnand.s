L0:
mov w8, 24
cset w10, hs
ubfiz x9, x8, 32, 31
cmp w9, w8
csetm w0, hi
fmaxnm s0, s0, s0