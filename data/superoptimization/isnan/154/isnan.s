L0:
mov w8, -32
fmov x9, d0
cset w9, ne
fcmle v0.4h, v0.4h, 0
cmp w9, w8
csetm w0, mi