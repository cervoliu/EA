L0:
mov x9, x0
mov x8, x1
sdiv x0, x0, x1
msub x1, x0, x1, x9
tbnz x9, 63, L1
tbnz x1, 63, L0
b L2
add x0, x0, 1
lslv x1, x9, x8
L1:
tbz x9, 63, L2
sub x9, x0, 1
add x8, x1, x8
csinc x0, x0, x9, lt
b.gt L2
L2:
ret