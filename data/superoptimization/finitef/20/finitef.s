mov w8, 7
bics w9, w8, wzr
L0:
sqrshrn2 v0.8h, v0.4s, asr 4
cset w0, gt