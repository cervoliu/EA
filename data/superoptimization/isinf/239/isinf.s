L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
cset w10, ne
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
fmov h1, x8
uxtb w2, w8
cmp w9, 0
asr w8, w8, 31
add w0, w8, 1
ret