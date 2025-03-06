sminv s0, v0.4s
mov w8, 2146435072
L0:
ubfx x9, x8, 16, 31
cset w10, ne
orr w9, w9, w10
ngcs w9, w8
cset w0, hi
ret