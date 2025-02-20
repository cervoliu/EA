__call_exitprocs:
.Ltmp0:
stp x29, x30, [sp, #-96]!
mov x29, sp
stp x19, x20, [sp, #16]
str x21, [sp, #32]
str w0, [sp, #60]
str x1, [sp, #48]
.Ltmp1:
adrp x0, .Ltmp0
add x0, x0, #0x0
ldr x19, [x0]
adrp x0, .Ltmp0
add x0, x0, #0x0
str x0, [sp, #88]
nop
cmp x19, #0x0
b.eq .Ltmp14  // b.none
add x20, x19, #0x110
ldr w0, [x19, #8]
sub w21, w0, #0x1
b .Ltmp13
.Ltmp2:
mov w0, #0x1 // #1
lsl w0, w0, w21
str w0, [sp, #84]
ldr x0, [sp, #48]
cmp x0, #0x0
b.eq .Ltmp3  // b.none
cmp x20, #0x0
b.eq .Ltmp10  // b.none
sxtw x0, w21
add x0, x0, #0x20
ldr x0, [x20, x0, lsl #3]
ldr x1, [sp, #48]
cmp x1, x0
b.ne .Ltmp10  // b.any
.Ltmp3:
sxtw x0, w21
add x0, x0, #0x2
ldr x0, [x19, x0, lsl #3]
str x0, [sp, #72]
ldr w0, [x19, #8]
sub w0, w0, #0x1
cmp w21, w0
b.ne .Ltmp4  // b.any
ldr w0, [x19, #8]
sub w0, w0, #0x1
str w0, [x19, #8]
b .Ltmp5
.Ltmp4:
sxtw x0, w21
add x0, x0, #0x2
str xzr, [x19, x0, lsl #3]
.Ltmp5:
ldr x0, [sp, #72]
cmp x0, #0x0
b.eq .Ltmp11  // b.none
ldr w0, [x19, #8]
str w0, [sp, #68]
cmp x20, #0x0
b.eq .Ltmp6  // b.none
ldr w1, [x20, #512]
ldr w0, [sp, #84]
and w0, w1, w0
cmp w0, #0x0
b.ne .Ltmp7  // b.any
.Ltmp6:
ldr x0, [sp, #72]
blr x0
b .Ltmp9
.Ltmp7:
ldr w1, [x20, #516]
ldr w0, [sp, #84]
and w0, w1, w0
cmp w0, #0x0
b.ne .Ltmp8  // b.any
sxtw x0, w21
ldr x0, [x20, x0, lsl #3]
ldr x2, [sp, #72]
mov x1, x0
ldr w0, [sp, #60]
blr x2
b .Ltmp9
.Ltmp8:
sxtw x0, w21
ldr x0, [x20, x0, lsl #3]
ldr x1, [sp, #72]
blr x1
.Ltmp9:
ldr w0, [x19, #8]
ldr w1, [sp, #68]
cmp w1, w0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #88]
ldr x0, [x0]
cmp x19, x0
b.eq .Ltmp12  // b.none
b .Ltmp1
.Ltmp10:
nop
b .Ltmp12
.Ltmp11:
nop
.Ltmp12:
sub w21, w21, #0x1
.Ltmp13:
cmp w21, #0x0
b.ge .Ltmp2  // b.tcont
b .Ltmp15
.Ltmp14:
nop
.Ltmp15:
nop
ldp x19, x20, [sp, #16]
ldr x21, [sp, #32]
ldp x29, x30, [sp], #96
ret