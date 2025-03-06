L0:
fmov x9, d0
ubfx x9, x9, 32, 31
fminnmv h1, v0.8h
mov w8, -3
orr w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1
ret
trn2 v0.16b, v1.16b, v1.16b