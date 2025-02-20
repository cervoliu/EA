tfind:
stp x29, x30, [sp, #-48]!
mov x29, sp
stp x19, x20, [sp, #16]
cbz x1, .Ltmp3
mov x19, x1
mov x20, x0
ldr x1, [x1]
str x21, [sp, #32]
mov x21, x2
cbnz x1, .Ltmp1
b .Ltmp2
.Ltmp0:
add x1, x19, #0x8
add x19, x19, #0x10
csel x19, x19, x1, ge // ge = tcont
ldr x1, [x19]
cbz x1, .Ltmp2
.Ltmp1:
ldr x1, [x1]
mov x0, x20
blr x21
cmp w0, #0x0
ldr x19, [x19]
cbnz w0, .Ltmp0
ldr x21, [sp, #32]
mov x0, x19
ldp x19, x20, [sp, #16]
ldp x29, x30, [sp], #48
ret
.Ltmp2:
ldr x21, [sp, #32]
.Ltmp3:
mov x19, #0x0 // #0
mov x0, x19
ldp x19, x20, [sp, #16]
ldp x29, x30, [sp], #48
ret