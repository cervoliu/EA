__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-96]!
str x27, [sp, #16]
stp x26, x25, [sp, #32]
stp x24, x23, [sp, #48]
stp x22, x21, [sp, #64]
stp x20, x19, [sp, #80]
mov x29, sp
adrp x21, .Ltmp0
ldr x22, [x21]
cbz x22, .Ltmp12
mov x19, x1
mov w20, w0
mov w23, #0x1 // #1
mov w24, #0x2 // #2
.Ltmp1:
add x25, x22, #0x110
ldr w8, [x22, #8]
b .Ltmp4
.Ltmp2:
mov w9, #0x7 // #7
.Ltmp3:
mov x8, x26
cmp w9, #0x2
b.eq .Ltmp11  // b.none
.Ltmp4:
cmp w8, #0x1
b.lt .Ltmp12  // b.tstop
sub x26, x8, #0x1
cbz x19, .Ltmp5
add x9, x22, w26, uxtw #3
ldr x9, [x9, #528]
cmp x9, x19
b.ne .Ltmp2  // b.any
.Ltmp5:
add x10, x22, w26, uxtw #3
ldr w11, [x22, #8]
ldr x9, [x10, #16]!
cmp x8, x11
b.ne .Ltmp6  // b.any
sub w10, w11, #0x1
str w10, [x22, #8]
cbnz x9, .Ltmp7
b .Ltmp2
.Ltmp6:
str xzr, [x10]
cbz x9, .Ltmp2
.Ltmp7:
sub w8, w8, #0x1
ldr w10, [x22, #784]
ldr w27, [x22, #8]
lsl w8, w23, w8
tst w10, w8
b.eq .Ltmp8  // b.none
and x10, x26, #0xffffffff
ldr w11, [x22, #788]
ldr x1, [x25, x10, lsl #3]
tst w11, w8
b.eq .Ltmp9  // b.none
mov x0, x1
blr x9
b .Ltmp10
.Ltmp8:
blr x9
b .Ltmp10
.Ltmp9:
mov w0, w20
blr x9
.Ltmp10:
ldr x8, [x21]
ldr w9, [x22, #8]
cmp x8, x22
ccmp w27, w9, #0x0, eq // eq = none
csel w9, wzr, w24, eq // eq = none
b .Ltmp3
.Ltmp11:
ldr x22, [x21]
cbnz x22, .Ltmp1
.Ltmp12:
ldp x20, x19, [sp, #80]
ldp x22, x21, [sp, #64]
ldp x24, x23, [sp, #48]
ldp x26, x25, [sp, #32]
ldr x27, [sp, #16]
ldp x29, x30, [sp], #96
ret