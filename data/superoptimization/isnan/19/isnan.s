cset w10, vs
mov w8, 2146435072
ubfx x9, x10, 0, 31
csinc x10, x10, x9, hs
L0:
cmp w9, w8
csetm w0, hi