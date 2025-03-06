frsqrte d1, d0
fmov x9, d1
cmp w9, 1
ubfiz x9, x9, 32, 31
cset w9, gt
mov w8, -2146435072
L0:
asr w8, w8, 31
adds w0, w8, 1