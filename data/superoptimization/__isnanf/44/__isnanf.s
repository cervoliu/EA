L0:
mov w8, -2
fmov w9, s0
cmp w9, w8
cset w0, hi
ret
sqshlu v0.8b, v0.8b, asr 5