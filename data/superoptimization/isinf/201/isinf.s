L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
cmp w9, 6
orr w8, w9, w8
asrv w9, w10, w9
orn w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
sbfiz x9, x9, 32, 31
subs w8, w10, w8