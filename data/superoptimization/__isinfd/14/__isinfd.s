mov w8, -2146435072
asr w8, w8, 31
sqxtn v0.8b, v0.8h
facge d0, d0, d0
adds w0, w8, 1
movi v0.2d, 0
fmla v0.2d, v0.2d, v0.2d
L0: