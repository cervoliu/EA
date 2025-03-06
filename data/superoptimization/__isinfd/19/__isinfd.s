L0:
mov w10, -128
mov w8, -2146435072
fmov x9, d0
srsra v0.4s, v0.4s, lsl 5
cset w10, ge
cmp w9, 0
asr w8, w8, 31
adds w0, w8, 1