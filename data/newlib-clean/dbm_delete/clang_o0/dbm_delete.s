dbm_delete:
sub sp, sp, #0x50
stp x29, x30, [sp, #64]
add x29, sp, #0x40
stur x1, [x29, #-24]
stur x2, [x29, #-16]
str x0, [sp, #32]
ldur x8, [x29, #-24]
add x1, sp, #0x8
str x8, [sp, #8]
ldursw x8, [x29, #-16]
str x8, [sp, #16]
ldr x8, [sp, #32]
ldr x8, [x8, #16]
ldr x0, [sp, #32]
mov w2, wzr
blr x8
str w0, [sp, #28]
ldr w8, [sp, #28]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
mov w8, #0xffffffff // #-1
stur w8, [x29, #-4]
b .Ltmp2
.Ltmp1:
stur wzr, [x29, #-4]
b .Ltmp2
.Ltmp2:
ldur w0, [x29, #-4]
ldp x29, x30, [sp, #64]
add sp, sp, #0x50
ret