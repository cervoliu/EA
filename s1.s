strncat:
L0:
mov x8, x0
tst x0, 7
b.ne L2
mov x9, -72340172838076674
sub x8, x0, 8
movk x9, 65279
L1:
ldr x10, [x8, 8]!
add x11, x10, x9
bic x10, x11, x10
tst x10, -9187201950435737472
b.eq L1
L2:
sub x8, x8, 1
L3:
ldrb w9, [x8, 1]!
cbnz w9, L3
cbz x2, L5
mov x9, xzr
L4:
ldrb w10, [x1, x9]
strb w10, [x8, x9]
cbz w10, L5
add x9, x9, 1
cmp x2, x9
b.ne L4
strb wzr, [x8, x9]
L5:
ret
