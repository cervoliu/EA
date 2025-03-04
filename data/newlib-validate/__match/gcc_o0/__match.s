__match:
sub sp, sp, #0x30
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
ldr x0, [x0]
str x0, [sp, #32]
b .Ltmp2
.Ltmp0:
ldr x0, [sp, #32]
add x0, x0, #0x1
str x0, [sp, #32]
ldr x0, [sp, #32]
ldrb w0, [x0]
str w0, [sp, #44]
ldr w0, [sp, #44]
cmp w0, #0x40
b.le .Ltmp1
ldr w0, [sp, #44]
cmp w0, #0x5a
b.gt .Ltmp1
ldr w0, [sp, #44]
add w0, w0, #0x20
str w0, [sp, #44]
.Ltmp1:
ldr w1, [sp, #44]
ldr w0, [sp, #28]
cmp w1, w0
b.eq .Ltmp2  // b.none
mov w0, #0x0 // #0
b .Ltmp3
.Ltmp2:
ldr x0, [sp]
add x1, x0, #0x1
str x1, [sp]
ldrb w0, [x0]
str w0, [sp, #28]
ldr w0, [sp, #28]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #32]
add x1, x0, #0x1
ldr x0, [sp, #8]
str x1, [x0]
mov w0, #0x1 // #1
.Ltmp3:
add sp, sp, #0x30
ret