L0:
fmov x9, d0
mov w8, -2146435072
csetm w10, gt
asr w8, w8, 31
frintp v0.2s, v0.2s
bfxil x9, x9, 32, 31
add w0, w8, 1
eon w9, w10, w9
mov w10, 2146435072
cmp w9, 0
orr w8, w9, w8
asr w9, w8, w10