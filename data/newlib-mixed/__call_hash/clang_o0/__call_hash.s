__call_hash:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
stur x0, [x29, #-8]
str x1, [sp, #16]
str w2, [sp, #12]
ldur x8, [x29, #-8]
ldr x8, [x8, #272]
ldr x0, [sp, #16]
ldrsw x1, [sp, #12]
blr x8
str w0, [sp, #8]
ldr w8, [sp, #8]
ldur x9, [x29, #-8]
ldr w9, [x9, #44]
and w8, w8, w9
str w8, [sp, #4]
ldr w8, [sp, #4]
ldur x9, [x29, #-8]
ldr w9, [x9, #40]
subs w8, w8, w9
cset w8, le
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #4]
ldur x9, [x29, #-8]
ldr w9, [x9, #48]
and w8, w8, w9
str w8, [sp, #4]
b .Ltmp1
.Ltmp1:
ldr w0, [sp, #4]
ldp x29, x30, [sp, #32]
add sp, sp, #0x30
ret