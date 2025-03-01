tfind:
stp x29, x30, [sp, #-48]!
mov x29, sp
stp x19, x20, [sp, #16]
mov x19, x1
cbz x1, .Ltmp6
str x21, [sp, #32]
mov x20, x0
mov x21, x2
ldr x0, [x1]
cbnz x0, .Ltmp4
ldr x21, [sp, #32]
b .Ltmp1
.Ltmp0:
ldr x0, [x19]
ldr x21, [sp, #32]
.Ltmp1:
ldp x19, x20, [sp, #16]
ldp x29, x30, [sp], #48
ret
.Ltmp2:
ldr x19, [x19]
add x19, x19, #0x8
.Ltmp3:
ldr x0, [x19]
cbz x0, .Ltmp5
.Ltmp4:
ldr x1, [x0]
mov x0, x20
blr x21
cbz w0, .Ltmp0
tbnz w0, #31, .Ltmp2
ldr x19, [x19]
add x19, x19, #0x10
b .Ltmp3
.Ltmp5:
ldr x21, [sp, #32]
b .Ltmp1
.Ltmp6:
mov x0, x1
b .Ltmp1