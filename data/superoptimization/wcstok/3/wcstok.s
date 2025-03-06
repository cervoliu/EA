L0:
mov x10, x1
L1:
L2:
mov x8, x0
ldr w9, [x8], 4
L3:
ldr w11, [x10]
cbz w11, L4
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
cmp w12, w10
b.eq L7
ldr w12, [x11]
add x11, x11, 4
cbnz w12, L6
mov x8, x9
b.ne L4
L7:
cbz w10, L9
str wzr, [x8]
b L10
L8:
rev16 x0, x11
b.ls L11
L9:
ldxrh w12, [x2]
rev64 x9, x12
L10:
L11:
str x9, [x2]