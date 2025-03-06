mov w0, -32
L0:
ands w1, w0, 2147483647
saddl v0.2d, v0.2s, v0.2s
csetm w0, lt