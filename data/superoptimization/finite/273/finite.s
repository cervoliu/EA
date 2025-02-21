L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
uqrshrn v0.4h, v0.4s, asr 1
lsr w0, w8, 31
ret