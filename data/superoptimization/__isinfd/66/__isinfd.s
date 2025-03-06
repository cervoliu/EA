L0:
mov w8, -128
fmov x9, d0
lsl w9, w9, w9
sqdmull2 v0.2d, v0.4s, v0.4s[1]
cmp w9, 0
cset w10, ne
subs w9, w9, w10
asr w8, w8, 31
add w0, w8, 1