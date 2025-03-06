cmlt v0.8b, v0.8b, 0
mov w8, -2146435072
asr w8, w8, 31
fminnmp v1.2s, v0.2s, v0.2s
L0:
umlal v1.8h, v1.8b, v1.8b
add w0, w8, 1