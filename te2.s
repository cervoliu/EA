__strtok_r:
L0:
L1:
cbnz x0, L2
ldr x0, [x2]
cbz x0, L11
L2:
mov x8, x0
mov x13, x1
L3:
ldrb w9, [x8], 1
cbz w9, L10
mov x10, x13
L4:
ldrb w11, [x10], 1
cbz w11, L6
cmp w9, w11
b.ne L4
cbz w3, L5
mov x0, x8
b L3
L5:
str x8, [x2]
strb wzr, [x0]
ret
L6:
mov x9, x8
L7:
ldrb w10, [x9], 1
cbz w10, L12
mov x11, x13
L8:
ldrb w12, [x11], 1
cbz w12, L9
cmp w12, w10
b.ne L8
strb wzr, [x8]
str x9, [x2]
ret
L9:
mov x8, x9
b L7
L10:
mov x0, xzr
str xzr, [x2]
L11:
ret
L12:
str xzr, [x2]
ret
