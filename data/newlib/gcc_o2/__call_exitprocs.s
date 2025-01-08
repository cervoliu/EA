__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-80]!
mov x29, sp
stp x21, x22, [sp, #32]
adrp x22, .Ltmp0
ldr x21, [x22]
cbz x21, .Ltmp5
stp x23, x24, [sp, #48]
mov w24, w0
mov w23, #0x1 // #1
stp x25, x26, [sp, #64]
mov x25, x1
stp x19, x20, [sp, #16]
.Ltmp1:
ldr w20, [x21, #8]
subs w19, w20, #0x1
b.mi .Ltmp4  // b.first
add x20, x21, w20, uxtw #3
.Ltmp2:
cbz x25, .Ltmp6
.Ltmp3:
ldr x0, [x20, #520]
cmp x0, x25
b.eq .Ltmp6  // b.none
sub w19, w19, #0x1
sub x20, x20, #0x8
cmn w19, #0x1
b.ne .Ltmp3  // b.any
.Ltmp4:
ldp x19, x20, [sp, #16]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
.Ltmp5:
ldp x21, x22, [sp, #32]
ldp x29, x30, [sp], #80
ret
.Ltmp6:
ldr w2, [x21, #8]
ldr x3, [x20, #8]
sub w2, w2, #0x1
cmp w2, w19
b.eq .Ltmp13  // b.none
str xzr, [x20, #8]
.Ltmp7:
cbz x3, .Ltmp10
ldr w1, [x21, #784]
add x0, x21, #0x110
ldr w26, [x21, #8]
lsl w2, w23, w19
tst w2, w1
b.ne .Ltmp11  // b.any
blr x3
.Ltmp8:
ldr w1, [x21, #8]
ldr x0, [x22]
cmp w1, w26
b.ne .Ltmp12  // b.any
.Ltmp9:
cmp x0, x21
b.ne .Ltmp12  // b.any
.Ltmp10:
sub w19, w19, #0x1
sub x20, x20, #0x8
cmn w19, #0x1
b.ne .Ltmp2  // b.any
b .Ltmp4
.Ltmp11:
ldr w1, [x0, #516]
ldr x0, [x20, #264]
tst w2, w1
b.ne .Ltmp14  // b.any
mov x1, x0
mov w0, w24
blr x3
ldr w1, [x21, #8]
ldr x0, [x22]
cmp w1, w26
b.eq .Ltmp9  // b.none
.Ltmp12:
cbz x0, .Ltmp4
mov x21, x0
b .Ltmp1
.Ltmp13:
str w19, [x21, #8]
b .Ltmp7
.Ltmp14:
blr x3
b .Ltmp8