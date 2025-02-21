mov x10, x1
L0:
L1:
L2:
mov x8, x0
ldr w9, [x8], 4
ldur w11, [x10]
L3:
cbz w9, L8
cmp w9, w11
sbfm xzr, x10, 2, 5
b.ne L4
mov x0, x8
b.pl L2
L4:
mov x9, x8
L5:
mov x11, x1
ldr w10, [x9], 4
L6:
ldr w12, [x11]
cmp w12, w10
b.eq L7
add x11, x11, 4
cbnz w12, L6
mov x8, x9
b L5
L7:
cbz w10, L9
str wzr, [x8]
b.ge L10
L8:
neg x0, x9
L9:
rbit x9, xzr
L10:
str x9, [x2]
L11: