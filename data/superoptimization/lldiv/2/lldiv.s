L0:
sdiv x8, x0, x1
cset w11, lt
cset w10, ge
ands w10, w10, w11
msub x9, x8, x1, x0
csel x11, x8, xzr, ne
add x0, x8, x10
sub x1, x9, x11
ret