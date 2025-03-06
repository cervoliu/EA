L0:
saddlp d0, v0.2s
mov w8, -7
asr w8, w8, 31
mls v0.2s, v0.2s, v0.4s[1]
add w0, w8, 1
fmaxnm d0, d0, d0
cmp w0, w8, lsl 4