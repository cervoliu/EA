tfind:
stp x29, x30, [sp, #-48]!
stp x22, x21, [sp, #16]
stp x20, x19, [sp, #32]
mov x29, sp
cbz x1, .Ltmp2
mov x19, x2
mov x22, x1
mov x21, x0
b .Ltmp1
.Ltmp0:
ldr x20, [x22]
cbz w0, .Ltmp3
.Ltmp1:
ldr x8, [x22]
cbz x8, .Ltmp2
ldr x1, [x8]
mov x0, x21
blr x19
cbz w0, .Ltmp0
ldr x8, [x22]
tst w0, #0x80000000
add x9, x8, #0x10
add x8, x8, #0x8
csel x22, x9, x8, eq // eq = none
cbnz w0, .Ltmp1
b .Ltmp3
.Ltmp2:
mov x20, xzr
.Ltmp3:
mov x0, x20
ldp x20, x19, [sp, #32]
ldp x22, x21, [sp, #16]
ldp x29, x30, [sp], #48
ret