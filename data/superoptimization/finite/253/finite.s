L0:
mov w8, -2146435072
lsr w0, w8, 31
fmov x9, d0
ret
bfi x9, x9, 32, 31
sbcs w8, w9, w8
sqshl v0.4s, v0.4s, asr 6