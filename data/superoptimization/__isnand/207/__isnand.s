mov w8, 0
L0:
ushll2 v0.8h, v0.16b, lsl 7
cset w0, hi
msub x0, x9, x1, x8