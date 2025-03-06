L0:
mov w8, -2146435072
fmov x9, d0
asr w8, w8, 31
fabd d0, d0, d0
add w0, w8, 1
mov w10, 2146435072
cmhs v0.2s, v0.2s, v0.2s
add w8, w9, w8