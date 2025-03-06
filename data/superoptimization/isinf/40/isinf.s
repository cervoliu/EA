mov w10, 2146435072
fmov x9, d0
ubfiz x9, x9, 32, 31
cmn w9, 0
mov w8, -2146435072
L0:
subs w9, w9, 16, lsl 12
subs w0, w9, w10
fminnmp v0.4s, v0.4s, v0.4s
asr w8, w8, 31
add w0, w8, 1