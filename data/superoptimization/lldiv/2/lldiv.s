sdiv x8, x0, x1
msub x9, x8, x1, x0
cmp x1, 3
cset w11, ls
ands w10, w8, w11
L0:
asrv x0, x8, x10
cmp x0, 24
sub x1, x9, x11
ret
smsubl x1, w1, w0, x2
lsrv x2, x9, x10