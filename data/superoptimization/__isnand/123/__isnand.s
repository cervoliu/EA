L0:
mov w8, 2146435072
ubfx x9, x8, 32, 31
cmp w9, w8
orr w9, w9, w9
fadd s0, s0, s0
cset w0, hi