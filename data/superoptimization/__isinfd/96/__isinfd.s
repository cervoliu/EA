smlal v0.2d, v0.2s, v0.2s[1]
suqadd v0.8h, v0.8h
L0:
mov w8, -2146435072
asr w8, w8, 31
fmaxnmp v0.2d, v0.2d, v0.2d
add w0, w8, 1