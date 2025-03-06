mov w10, 2146435072
mov w8, -128
L0:
asr w8, w8, 31
add w0, w8, 1
frsqrte d0, d0
smlal v0.2d, v0.2s, v0.2s