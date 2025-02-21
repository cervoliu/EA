fmov x9, d0
movi v0.2d, 0
sqrshrn2 v0.8h, v0.4s, asr 6
mov w8, 1
frintm v0.4h, v0.4h
L0:
fmls v0.8h, v0.8h, v0.8h
ngcs w8, w9
cset w0, vs