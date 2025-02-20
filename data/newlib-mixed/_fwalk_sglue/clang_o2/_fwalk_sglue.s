_fwalk_sglue:
stp x29, x30, [sp, #-64]!
stp x24, x23, [sp, #16]
stp x22, x21, [sp, #32]
stp x20, x19, [sp, #48]
mov x29, sp
mov x19, x2
mov x20, x1
mov x21, x0
mov w22, wzr
b .Ltmp1
.Ltmp0:
ldr x19, [x19]
cbz x19, .Ltmp4
.Ltmp1:
ldr w8, [x19, #8]
cmp w8, #0x1
b.lt .Ltmp0  // b.tstop
ldr x23, [x19, #16]
add w24, w8, #0x1
b .Ltmp3
.Ltmp2:
add x23, x23, #0xb0
sub w24, w24, #0x1
cmp w24, #0x1
b.ls .Ltmp0  // b.plast
.Ltmp3:
ldrh w8, [x23, #16]
cmp w8, #0x2
b.cc .Ltmp2  // b.lo, b.ul, b.last
ldrsh w8, [x23, #18]
cmn w8, #0x1
b.eq .Ltmp2  // b.none
mov x0, x21
mov x1, x23
blr x20
orr w22, w0, w22
b .Ltmp2
.Ltmp4:
mov w0, w22
ldp x20, x19, [sp, #48]
ldp x22, x21, [sp, #32]
ldp x24, x23, [sp, #16]
ldp x29, x30, [sp], #64
ret