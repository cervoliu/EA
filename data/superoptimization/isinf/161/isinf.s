L0:
fmov x9, d0
csetm w10, ne
mov w8, -2146435072
dup v1.8h, w10
mov w0, 31
fmulx v1.2s, v1.2s, v1.2s
asr w8, w8, 31
add w0, w8, 1