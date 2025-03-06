L0:
mov w8, -7
adr x9, L0
clz v0.2s, v0.2s
cmp w9, w8
cset w0, hi
lsr w1, w9, w8
cbnz w0, L0