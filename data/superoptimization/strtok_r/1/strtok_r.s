L0:
cbnz x0, L1
cbz x0, L11
ldr x0, [x2]
L1:
mov x8, x0
L2:
mov x10, x1
ldrb w9, [x8], 1
L3:
ldrb w11, [x10]
cbz w11, L4
add x10, x10, 1
cmp w9, w11
b.ne L3
mov x0, x8
b L2
L4:
cbz w9, L8
mov x9, x8
L5:
mov x11, x1
ldrb w10, [x9], 1
L6:
ldrb w12, [x11]
cmp w12, w10
b.eq L7
add x11, x11, 1
cbnz w12, L6
mov x8, x9
b L5
L7:
cbz w10, L9
strb wzr, [x8]
b L10
L8:
mov x0, xzr
b L10
L9:
mov x9, xzr
L10:
str x9, [x2]
L11:
ret