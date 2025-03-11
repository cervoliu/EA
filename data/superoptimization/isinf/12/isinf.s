fmov x9, d0
lsrv w9, w9, w9
L0:
cmp w9, 0
mov w8, -2146435072
asr w8, w8, 31
fmul v1.4s, v0.4s, v0.4s
add w0, w8, 1