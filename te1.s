__strtok_r:
L0:
cbnz x0, L1
ldr x0, [x2]
cbz x0, L11
L1:
mov x8, x0
cbz w3, L4
L2:
ldrb w9, [x8], 1
mov x10, x1
L3:
ldrb w11, [x10]
cbz w11, L6
add x10, x10, 1
cmp w9, w11
b.ne L3
mov x0, x8
b L2
L4:
ldrb w9, [x8], 1
mov x10, x1
L5:
ldrb w11, [x10]
cbz w11, L6
add x10, x10, 1
cmp w9, w11
b.ne L5
str x8, [x2]
strb wzr, [x0]
ret
L6:
cbz w9, L10
mov x9, x8
L7:
ldrb w10, [x9], 1
mov x11, x1
L8:
ldrb w12, [x11]
cmp w12, w10
b.eq L9
add x11, x11, 1
cbnz w12, L8
mov x8, x9
b L7
L9:
cbz w10, L12
strb wzr, [x8]
str x9, [x2]
ret
L10:
mov x0, xzr
str xzr, [x2]
L11:
ret
L12:
str xzr, [x2]
ret
