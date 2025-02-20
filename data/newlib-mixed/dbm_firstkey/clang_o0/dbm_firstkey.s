dbm_firstkey:
sub sp, sp, #0x50
stp x29, x30, [sp, #64]
add x29, sp, #0x40
stur x0, [x29, #-24]
ldur x8, [x29, #-24]
ldr x8, [x8, #40]
ldur x0, [x29, #-24]
add x1, sp, #0x10
mov x2, sp
mov w3, #0x3 // #3
blr x8
stur w0, [x29, #-28]
ldur w8, [x29, #-28]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str xzr, [sp, #16]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
stur x8, [x29, #-16]
ldr x8, [sp, #24]
stur w8, [x29, #-8]
ldur x0, [x29, #-16]
ldur x1, [x29, #-8]
ldp x29, x30, [sp, #64]
add sp, sp, #0x50
ret