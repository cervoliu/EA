fmaxnm d0, d0, d0
mov w8, -2146435072
orr v0.4h, 5, lsl 0
L0:
fmaxnm d0, d0, d0
csetm x1, lo
asr w8, w8, 31
add w0, w8, 1