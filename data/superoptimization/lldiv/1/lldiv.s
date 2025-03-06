sdiv x8, x0, x1
cset w10, ge
msub x9, x8, x1, x0
tbnz w10, 2, L0
csetm w11, lt
ands w10, w10, w11
csneg x11, x1, xzr, gt
adcs x1, x9, x11
L0:
bic x0, x8, x10