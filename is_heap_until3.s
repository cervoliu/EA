L0:
L1:
cbz w3, L3
sub x9, x1, x0
mov x8, x0
mov x0, x1
asr x9, x9, 2
subs x9, x9, 2
b.lt L5
lsr x10, x9, 1
add x0, x8, 8
add x10, x10, 1
L2:
ldr w11, [x8]
ldp w12, w13, [x0, -4]
cmp w11, w12
b.lt L4
cbz x9, L3
cmp w11, w13
b.lt L5
subs x10, x10, 1
add x8, x8, 4
sub x9, x9, 2
add x0, x0, 8
b.ne L2
L3:
mov x0, x1
ret
L4:
sub x0, x0, 4
L5:
ret

