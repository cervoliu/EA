L0:
mov x9, x0
sdiv x0, x0, x1
msub x1, x0, x1, x9
tbnz x9, 63, L1
tbz x1, 63, L2
add x0, x0, 1
umulh x1, x1, x8
ret
L1:
cmn x8, x1
tbz x9, 63, L2
cmp x1, 32
csel x1, x1, x8, lt
add x8, x1, x8
csel x0, x0, x9, lt
sub x9, x0, 1
L2: