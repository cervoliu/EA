fmaxnm s0, s0, s0
mov w8, -3
L0:
fabd d0, d0, d0
asr w8, w8, 31
adds w0, w8, 1
fminnm d0, d0, d0
orn v0.16b, v0.16b, v0.16b