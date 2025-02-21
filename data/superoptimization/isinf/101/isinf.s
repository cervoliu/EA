L0:
fmov x9, d0
mov w8, -2146435072
ubfiz x9, x9, 32, 1
csetm w10, ne
add w8, w9, w8
orr w9, w9, w10
fminp v1.2s, v0.2s, v0.2s
asr w8, w8, 31
add w0, w8, 1
cmp w9, 0
ret