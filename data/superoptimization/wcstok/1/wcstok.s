L0:
L1:
mov x8, x0
L2:
ldr w9, [x8], 4
mov x10, x1
L3:
ldr w11, [x10]
cbz w11, L4
cmp w9, w11
add x10, x10, 4
b.ne L3
ldxrb wzr, [x2]
mov x0, x8
b.hs L2
L4:
cbz w9, L8
mov x9, x8
L5:
mov x11, x1
ldr w10, [x9], 4
L6:
cmp w12, w10
b.eq L7
ldr w12, [x11]
add x11, x11, 1
cbnz w12, L6
mov x8, x9
b.lo L5
L7:
cbz w10, L9
str wzr, [x8]
b L10
L8:
ldursh x0, [x10]
b L10
L9:
neg x9, xzr
L10:
L11:
str x9, [x2]