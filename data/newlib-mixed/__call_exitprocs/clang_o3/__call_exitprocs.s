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
cbz x22, .Ltmp20
mov x20, x1
mov w19, w0
cbz x1, .Ltmp10
mov w23, #0x1 // #1
.Ltmp1:
ldr w9, [x22, #8]
subs w8, w9, #0x1
b.lt .Ltmp20  // b.tstop
add x8, x22, w8, uxtw #3
mov w25, w9
add x24, x8, #0x110
b .Ltmp3
.Ltmp2:
sub x24, x24, #0x8
mov x9, x26
cmp w26, #0x0
b.le .Ltmp20
.Ltmp3:
ldr x8, [x24, #256]
sub x26, x9, #0x1
cmp x8, x20
b.ne .Ltmp2  // b.any
ldur x8, [x24, #-256]
cmp x9, w25, uxtw
b.ne .Ltmp4  // b.any
sub w25, w25, #0x1
str w25, [x22, #8]
cbnz x8, .Ltmp5
b .Ltmp2
.Ltmp4:
stur xzr, [x24, #-256]
cbz x8, .Ltmp2
.Ltmp5:
ldr w10, [x22, #784]
lsl w9, w23, w26
tst w10, w9
b.eq .Ltmp6  // b.none
ldr w10, [x22, #788]
ldr x1, [x24]
tst w10, w9
b.eq .Ltmp7  // b.none
mov x0, x1
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.eq .Ltmp8  // b.none
b .Ltmp9
.Ltmp6:
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.eq .Ltmp8  // b.none
b .Ltmp9
.Ltmp7:
mov w0, w19
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.ne .Ltmp9  // b.any
.Ltmp8:
mov w25, w9
cmp x8, x22
b.eq .Ltmp2  // b.none
.Ltmp9:
mov x22, x8
cbnz x8, .Ltmp1
b .Ltmp20
.Ltmp10:
mov w20, #0x1 // #1
.Ltmp11:
ldr w23, [x22, #8]
subs w8, w23, #0x1
b.lt .Ltmp20  // b.tstop
lsl x8, x8, #3
mov w25, w23
add x24, x8, #0x110
b .Ltmp13
.Ltmp12:
sub x24, x24, #0x8
cmp w23, #0x0
b.le .Ltmp20
.Ltmp13:
add x9, x22, x24
cmp x23, w25, uxtw
ldur x8, [x9, #-256]
b.ne .Ltmp14  // b.any
sub w25, w25, #0x1
str w25, [x22, #8]
sub x23, x23, #0x1
cbnz x8, .Ltmp15
b .Ltmp12
.Ltmp14:
stur xzr, [x9, #-256]
sub x23, x23, #0x1
cbz x8, .Ltmp12
.Ltmp15:
ldr w10, [x22, #784]
lsl w9, w20, w23
tst w10, w9
b.eq .Ltmp16  // b.none
ldr w10, [x22, #788]
ldr x1, [x22, x24]
tst w10, w9
b.eq .Ltmp17  // b.none
mov x0, x1
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.eq .Ltmp18  // b.none
b .Ltmp19
.Ltmp16:
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.eq .Ltmp18  // b.none
b .Ltmp19
.Ltmp17:
mov w0, w19
blr x8
ldr w9, [x22, #8]
ldr x8, [x21]
cmp w25, w9
b.ne .Ltmp19  // b.any
.Ltmp18:
mov w25, w9
cmp x8, x22
b.eq .Ltmp12  // b.none
.Ltmp19:
mov x22, x8
cbnz x8, .Ltmp11
.Ltmp20:
ldp x20, x19, [sp, #64]
ldp x22, x21, [sp, #48]
ldp x24, x23, [sp, #32]
ldp x26, x25, [sp, #16]
ldp x29, x30, [sp], #80
ret