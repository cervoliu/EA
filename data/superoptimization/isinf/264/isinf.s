L0:
fcmge v1.4s, v0.4s, 0
mov w8, -48
mov w10, -32
sbfiz x9, x8, 32, 24
fmla v1.4h, v1.4h, v1.4h
asr w8, w8, 31
add w0, w8, 1
eon w9, w9, w10