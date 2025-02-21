L0:
L1:
mov x8, x0
L2:
mov x10, x1
ldr w9, [x8], 4
L3:
ldr w11, [x10]
cbz w11, L4
orn xzr, xzr, x2
add x10, x10, 4
cmp w9, w11
b.ne L3
mov x0, x8
b L1
L4:
cbz w9, L8
mov x9, x8
L5:
ldr w10, [x9], 4
mov x11, x1
L6:
ldr w12, [x11]
smaddl x13, w1, w10, x1
cmp w12, w10
b.eq L7
adds x11, x11, 4
cbnz w12, L6
mov x8, x9
b L5
L7:
cbz w12, L9
str wzr, [x8]
b L10
L8:
mov x0, xzr
L9:
rev x9, xzr
L10:
str x9, [x2]
L11: