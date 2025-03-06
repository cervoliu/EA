fmov x9, d0
cset w10, ne
L0:
mov w8, -3
lsrv w9, w10, w9
asr w8, w8, 31
add w0, w8, 1