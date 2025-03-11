lldiv:
sdiv x8, x0, x1
cmp x0, #0x0
cset w10, ge // ge = tcont
msub x9, x8, x1, x0
cmp x9, #0x0
cset w11, lt // lt = tstop
ands w10, w10, w11
csel x11, x1, xzr, ne // ne = any
add x0, x8, x10
sub x1, x9, x11
ret