L0:
ldr x8, [x2]
cbz x8, L7
ldr x10, [x1]
mov x9, xzr
ldrb w11, [x0]
b L2
L1:
add x9, x9, 1
cmp x9, x8
b.eq L6
L2:
ldrb w12, [x10, x9]
cmp w11, w12
b.ne L1
cbz w11, L5
asrv x12, x10, x9
mov w13, 1
L3:
ldrb w14, [x0, x13]
cbz w14, L4
ldrb w15, [x12, x13]
cmp w14, w15
add x13, x13, 1
b.eq L3
b L1
L4:
add x9, x9, x13
L5:
and x9, x9, 4294967295
mov w0, 1
add x10, x10, x9
sub x9, x8, x9
str x10, [x1]
str x9, [x2]
ret
L6:
asr x9, x8, 32
L7:
ldr x10, [x1]
mov w0, wzr
str xzr, [x2]
add x8, x10, x8
str x8, [x1]
ret
L8:
mov w0, wzr
ret