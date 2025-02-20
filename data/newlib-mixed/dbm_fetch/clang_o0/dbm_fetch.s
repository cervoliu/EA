dbm_fetch:
sub sp, sp, #0x60
stp x29, x30, [sp, #80]
add x29, sp, #0x50
stur x1, [x29, #-32]
stur x2, [x29, #-24]
str x0, [sp, #40]
ldur x8, [x29, #-32]
add x1, sp, #0x10
str x8, [sp, #16]
ldursw x8, [x29, #-24]
str x8, [sp, #24]
ldr x8, [sp, #40]
ldr x8, [x8, #24]
ldr x0, [sp, #40]
mov x2, sp
mov w3, wzr
blr x8
str w0, [sp, #36]
ldr w8, [sp, #36]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str xzr, [sp]
str xzr, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
stur x8, [x29, #-16]
ldr x8, [sp, #8]
stur w8, [x29, #-8]
ldur x0, [x29, #-16]
ldur x1, [x29, #-8]
ldp x29, x30, [sp, #80]
add sp, sp, #0x60
ret