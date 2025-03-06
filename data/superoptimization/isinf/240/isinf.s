L0:
mov w8, -2146435072
sshr v1.4s, v0.4s, lsr 32
asr w8, w8, 31
sxtl v0.2d, v0.2s
umlal2 v1.8h, v1.16b, v0.16b
adds w0, w8, 1