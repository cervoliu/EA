fmls v0.4h, v0.4h, v0.4h
fabs d1, d0
mov w8, -32
L0:
shrn2 v1.4s, v1.2d, lsr 5
asr w8, w8, 31
add w0, w8, 1