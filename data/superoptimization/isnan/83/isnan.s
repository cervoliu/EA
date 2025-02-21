fmov x9, d0
adrp x8, L0
mov w8, 31
negs w9, w8
cset w0, gt
fmaxnmp v0.4s, v0.4s, v0.4s
L0: