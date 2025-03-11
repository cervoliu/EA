fmov w10, h0
mov w8, -2146435072
csetm w10, lt
fmov s1, w10
sqsub v1.16b, v1.16b, v1.16b
asr w8, w8, 31
fmov x1, v0.2d[1]
L0:
add w0, w8, 1