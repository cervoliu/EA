cset w10, eq
mov w8, -8
ands w9, w8, w10
frinta v0.2d, v0.2d
csetm w0, ne
L0: