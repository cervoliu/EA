fmov x9, d0
fsub s0, s0, s0
mov w8, -2146435072
L0:
cmn w9, 31
asr w8, w8, 31
add w0, w8, 1
fmaxp v0.4h, v0.4h, v0.4h
raddhn v0.8b, v0.8h, v0.8h