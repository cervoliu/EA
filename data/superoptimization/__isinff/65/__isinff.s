L0:
mov w8, 2139095040
cmp w9, w8
ngc x9, x1
cbnz w1, L0
cset w0, pl
ret