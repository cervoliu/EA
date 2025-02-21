L0:
sdiv x8, x0, x1
cmp x0, 0
msub x9, x8, x1, x0
cset w10, ge
cmp x9, 0
cset w11, lt
ands w10, w10, w11
csel x11, x1, xzr, ne
asrv x0, x8, x10
sub x1, x9, x11
ret
rev16 x1, x10