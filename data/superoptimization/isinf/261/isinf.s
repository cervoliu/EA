mov w8, -8
L0:
mov w10, 16
asr w8, w8, 31
fminp v1.8h, v0.8h, v0.8h
adds w0, w8, 1
fmov x9, d0
fcmgt h0, h1, h1
orr w8, w9, w8
cmp w9, 0