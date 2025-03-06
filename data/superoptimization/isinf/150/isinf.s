L0:
mov w8, -2146435072
asr w8, w8, 31
sminv h1, v0.8h
asrv w9, w8, w8
orr w10, w9, w8
add w0, w8, 1
ubfiz x10, x9, 32, 1
csetm w10, ne
uminv s1, v1.4s