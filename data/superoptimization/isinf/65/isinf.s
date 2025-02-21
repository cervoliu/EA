L0:
csetm w10, ne
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
orr w9, w9, w10
cmp w9, 0
mov w0, 2146435072
lsr x9, x10, x8
sub w9, w10, w9
asr w8, w8, 31
orr w8, w9, w8
umaxv h1, v0.8h
add w0, w8, 1
ret