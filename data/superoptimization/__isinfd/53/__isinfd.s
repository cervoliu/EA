facge s0, s0, s0
fmov x9, d0
mov w8, -8
asrv w8, w9, w8
sqshrun v0.8b, v0.8h, asr 3
L0:
add w0, w8, 1