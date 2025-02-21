L0:
fmov x9, d0
csetm w10, ls
orr w9, w9, w10
cmp w9, 0
ubfx x9, x9, 32, 31
ushl v1.4s, v0.4s, v0.4s
mov w8, -2146435072
sub w9, w10, w9
fmaxv h1, v0.4h
asr w8, w8, 31
add w0, w8, 1
ret