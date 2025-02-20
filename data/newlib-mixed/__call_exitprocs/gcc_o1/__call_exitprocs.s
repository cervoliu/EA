__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-80]!
mov x29, sp
stp x21, x22, [sp, #32]
stp x23, x24, [sp, #48]
stp x25, x26, [sp, #64]
mov w25, w0
mov x22, x1
adrp x0, .Ltmp0
ldr x21, [x0]
mov w23, #0x1 // #1
mov x24, x0
cbz x21, .Ltmp12
stp x19, x20, [sp, #16]
.Ltmp1:
ldr w19, [x21, #8]
subs w20, w19, #0x1
b.mi .Ltmp13  // b.first
add x19, x21, w19, sxtw #3
b .Ltmp7
.Ltmp2:
adrp x0, .Ltmp0
ldr x21, [x0]
cbnz x21, .Ltmp1
ldp x19, x20, [sp, #16]
b .Ltmp12
.Ltmp3:
str w20, [x21, #8]
b .Ltmp9
.Ltmp4:
blr x3
.Ltmp5:
ldr w0, [x21, #8]
cmp w0, w26
b.ne .Ltmp2  // b.any
ldr x0, [x24]
cmp x0, x21
b.ne .Ltmp2  // b.any
.Ltmp6:
sub w20, w20, #0x1
sub x19, x19, #0x8
cmn w20, #0x1
b.eq .Ltmp11  // b.none
.Ltmp7:
cbz x22, .Ltmp8
ldr x0, [x19, #520]
cmp x0, x22
b.ne .Ltmp6  // b.any
.Ltmp8:
mov x4, x19
ldr x3, [x19, #8]
ldr w2, [x21, #8]
sub w2, w2, #0x1
cmp w2, w20
b.eq .Ltmp3  // b.none
str xzr, [x19, #8]
.Ltmp9:
cbz x3, .Ltmp6
ldr w26, [x21, #8]
lsl w0, w23, w20
ldr w1, [x21, #784]
tst w0, w1
b.eq .Ltmp4  // b.none
ldr w1, [x21, #788]
tst w0, w1
b.ne .Ltmp10  // b.any
ldr x1, [x4, #264]
mov w0, w25
blr x3
b .Ltmp5
.Ltmp10:
ldr x0, [x4, #264]
blr x3
b .Ltmp5
.Ltmp11:
ldp x19, x20, [sp, #16]
.Ltmp12:
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x29, x30, [sp], #80
ret
.Ltmp13:
ldp x19, x20, [sp, #16]
b .Ltmp12