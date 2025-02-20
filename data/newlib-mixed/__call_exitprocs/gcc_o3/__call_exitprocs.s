__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-80]!
mov x29, sp
stp x23, x24, [sp, #48]
adrp x23, .Ltmp0
stp x21, x22, [sp, #32]
ldr x21, [x23]
cbz x21, .Ltmp19
stp x19, x20, [sp, #16]
mov w24, w0
stp x25, x26, [sp, #64]
mov w25, #0x1 // #1
mov x26, x1
mov w22, w25
cbz x1, .Ltmp8
.Ltmp1:
ldr w19, [x21, #8]
subs w20, w19, #0x1
b.mi .Ltmp18  // b.first
add x19, x21, w19, uxtw #3
b .Ltmp3
.Ltmp2:
sub w20, w20, #0x1
sub x19, x19, #0x8
cmn w20, #0x1
b.eq .Ltmp18  // b.none
.Ltmp3:
ldr x2, [x19, #520]
cmp x2, x26
b.ne .Ltmp2  // b.any
ldr w22, [x21, #8]
ldr x2, [x19, #8]
sub w0, w22, #0x1
cmp w0, w20
b.eq .Ltmp15  // b.none
str xzr, [x19, #8]
.Ltmp4:
cbz x2, .Ltmp2
ldr w1, [x21, #784]
add x0, x21, #0x110
lsl w3, w25, w20
tst w3, w1
b.ne .Ltmp14  // b.any
blr x2
.Ltmp5:
ldr w1, [x21, #8]
ldr x0, [x23]
cmp w1, w22
b.ne .Ltmp6  // b.any
cmp x21, x0
b.eq .Ltmp2  // b.none
.Ltmp6:
cbz x0, .Ltmp18
mov x21, x0
b .Ltmp1
.Ltmp7:
cbz x1, .Ltmp18
mov x21, x1
.Ltmp8:
ldr w0, [x21, #8]
subs w19, w0, #0x1
b.mi .Ltmp18  // b.first
sxtw x19, w19
add x25, x21, #0x10
mov w20, w0
add x26, x21, #0x110
sub w1, w20, #0x1
mov w0, w19
ldr x3, [x25, x19, lsl #3]
cmp w1, w19
b.eq .Ltmp13  // b.none
nop
nop
.Ltmp9:
str xzr, [x25, x19, lsl #3]
.Ltmp10:
cbz x3, .Ltmp12
ldr w1, [x26, #512]
lsl w2, w22, w0
tst w2, w1
b.eq .Ltmp17  // b.none
ldr w1, [x26, #516]
ldr x0, [x26, x19, lsl #3]
tst w2, w1
b.eq .Ltmp20  // b.none
blr x3
.Ltmp11:
ldr w0, [x21, #8]
ldr x1, [x23]
cmp w20, w0
b.ne .Ltmp7  // b.any
cmp x21, x1
b.ne .Ltmp7  // b.any
.Ltmp12:
sub x19, x19, #0x1
tbnz w19, #31, .Ltmp18
ldr w0, [x21, #8]
ldr x3, [x25, x19, lsl #3]
mov w20, w0
sub w1, w20, #0x1
mov w0, w19
cmp w1, w19
b.ne .Ltmp9  // b.any
.Ltmp13:
mov w20, w19
str w19, [x21, #8]
b .Ltmp10
.Ltmp14:
ldr w1, [x0, #516]
ldr x0, [x19, #264]
tst w3, w1
b.ne .Ltmp16  // b.any
mov x1, x0
mov w0, w24
blr x2
b .Ltmp5
.Ltmp15:
mov w22, w20
str w20, [x21, #8]
b .Ltmp4
.Ltmp16:
blr x2
b .Ltmp5
.Ltmp17:
blr x3
b .Ltmp11
.Ltmp18:
ldp x19, x20, [sp, #16]
ldp x25, x26, [sp, #64]
.Ltmp19:
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x29, x30, [sp], #80
ret
.Ltmp20:
mov x1, x0
mov w0, w24
blr x3
b .Ltmp11