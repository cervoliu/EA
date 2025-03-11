L0:
cset w10, ge
sdiv x8, x0, x1
cset w11, lt
msub x9, x8, x1, x0
cmp x0, 0
ands w10, w10, w11
csel x11, x8, xzr, ne
add x0, x8, x10
sub x1, x9, x11
ret
mneg x9, x9, x0