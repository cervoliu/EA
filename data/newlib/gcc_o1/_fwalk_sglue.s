_fwalk_sglue:
stp x29, x30, [sp, #-64]!
mov x29, sp
stp x19, x20, [sp, #16]
stp x21, x22, [sp, #32]
stp x23, x24, [sp, #48]
mov x24, x0
mov x23, x1
mov x22, x2
mov w21, #0x0 // #0
b .Ltmp3
.Ltmp0:
add x19, x19, #0xb0
cmp x19, x20
b.eq .Ltmp2  // b.none
.Ltmp1:
ldrh w3, [x19, #16]
cmp w3, #0x1
b.ls .Ltmp0  // b.plast
ldrsh w0, [x19, #18]
cmn w0, #0x1
b.eq .Ltmp0  // b.none
mov x1, x19
mov x0, x24
blr x23
orr w21, w21, w0
b .Ltmp0
.Ltmp2:
ldr x22, [x22]
cbz x22, .Ltmp4
.Ltmp3:
ldr x19, [x22, #16]
ldr w3, [x22, #8]
cmp w3, #0x0
b.le .Ltmp2
mov w0, w3
add x20, x0, w3, uxtw #2
add x20, x0, x20, lsl #1
add x20, x19, x20, lsl #4
b .Ltmp1
.Ltmp4:
mov w0, w21
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x29, x30, [sp], #64
ret