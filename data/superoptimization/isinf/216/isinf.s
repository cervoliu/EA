L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
mov w10, 64
add w8, w9, w8
sbc w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
movz w2, 31, 16
smlal v1.2d, v0.2s, v1.2s[0]