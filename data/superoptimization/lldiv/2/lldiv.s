sdiv x8, x0, x1
msub x9, x8, x1, x0
cset w10, ge
csetm w11, lt
ands w10, w10, w11
csneg x11, x0, xzr, gt
adcs x1, x9, x11
L0:
asrv x0, x8, x10