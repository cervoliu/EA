__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-80]!
stp x26, x25, [sp, #16]
stp x24, x23, [sp, #32]
stp x22, x21, [sp, #48]
stp x20, x19, [sp, #64]
mov x29, sp
adrp x21, .Ltmp0
ldr x22, [x21]
cbz x22, .Ltmp11
mov x19, x1
mov w20, w0
mov w23, #0x1 // #1
.Ltmp1:
ldr w9, [x22, #8]
subs w8, w9, #0x1
b.lt .Ltmp11  // b.tstop
add x8, x22, w8, uxtw #3
mov w25, w9
add x24, x8, #0x110
b .Ltmp3
.Ltmp2:
sub x24, x24, #0x8
mov x9, x26
cmp w26, #0x0
b.le .Ltmp11
.Ltmp3:
sub x26, x9, #0x1
cbz x19, .Ltmp4
ldr x8, [x24, #256]
cmp x8, x19
b.ne .Ltmp2  // b.any
.Ltmp4:
ldur x8, [x24, #-256]
cmp x9, w25, uxtw
b.ne .Ltmp5  // b.any
sub w25, w25, #0x1
str w25, [x22, #8]
cbnz x8, .Ltmp6
b .Ltmp2
.Ltmp5:
stur xzr, [x24, #-256]
cbz x8, .Ltmp2
.Ltmp6:
ldr w10, [x22, #784]
lsl w9, w23, w26
tst w10, w9
b.eq .Ltmp7  // b.none
ldr w10, [x22, #788]
ldr x1, [x24]
tst w10, w9
b.eq .Ltmp8  // b.none
mov x0, x1
blr x8
b .Ltmp9
.Ltmp7:
blr x8
b .Ltmp9
.Ltmp8:
mov w0, w20
blr x8
.Ltmp9:
ldr w8, [x22, #8]
cmp w25, w8
b.ne .Ltmp10  // b.any
ldr x9, [x21]
mov w25, w8
cmp x9, x22
b.eq .Ltmp2  // b.none
.Ltmp10:
ldr x22, [x21]
cbnz x22, .Ltmp1
.Ltmp11:
ldp x20, x19, [sp, #64]
ldp x22, x21, [sp, #48]
ldp x24, x23, [sp, #32]
ldp x26, x25, [sp, #16]
ldp x29, x30, [sp], #80
ret