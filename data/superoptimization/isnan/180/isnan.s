L0:
mov w8, 4
uqrshrn v0.8b, v0.8h, lsl 6
cset w9, ge
cmp w9, w8
cset w0, hi
ret