L0:
fmov x9, d0
ubfx x9, x9, 32, 5
cset w10, ne
sxtb w9, w9
cmp w9, 0
fmax d0, d0, d0
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1