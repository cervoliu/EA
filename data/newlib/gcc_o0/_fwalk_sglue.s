_fwalk_sglue:
stp x29, x30, [sp, #-64]!
mov x29, sp
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
str wzr, [sp, #48]
.Ltmp0:
ldr x0, [sp, #24]
ldr x0, [x0, #16]
str x0, [sp, #56]
ldr x0, [sp, #24]
ldr w0, [x0, #8]
str w0, [sp, #52]
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #56]
ldrsh w0, [x0, #16]
cmp w0, #0x0
b.eq .Ltmp2  // b.none
ldr x0, [sp, #56]
ldrsh w0, [x0, #16]
cmp w0, #0x1
b.eq .Ltmp2  // b.none
ldr x0, [sp, #56]
ldrsh w0, [x0, #18]
cmn w0, #0x1
b.eq .Ltmp2  // b.none
ldr x2, [sp, #32]
ldr x1, [sp, #56]
ldr x0, [sp, #40]
blr x2
mov w1, w0
ldr w0, [sp, #48]
orr w0, w0, w1
str w0, [sp, #48]
.Ltmp2:
ldr x0, [sp, #56]
add x0, x0, #0xb0
str x0, [sp, #56]
.Ltmp3:
ldr w0, [sp, #52]
sub w0, w0, #0x1
str w0, [sp, #52]
ldr w0, [sp, #52]
cmp w0, #0x0
b.ge .Ltmp1  // b.tcont
ldr x0, [sp, #24]
ldr x0, [x0]
str x0, [sp, #24]
ldr x0, [sp, #24]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
ldr w0, [sp, #48]
ldp x29, x30, [sp], #64
ret