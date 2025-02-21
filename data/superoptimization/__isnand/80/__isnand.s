L0:
fmov x9, d0
cset w10, ne
fcmgt v0.4h, v0.4h, 0
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, w8
cset w0, hi
ret
sqshl v0.2s, v0.2s, asr 5