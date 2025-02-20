_fwalk_sglue:
stp x29, x30, [sp, #-80]!
mov x29, sp
stp x21, x22, [sp, #32]
mov x22, x2
mov w21, #0x0 // #0
stp x23, x24, [sp, #48]
mov x23, x0
mov x24, x1
stp x19, x20, [sp, #16]
str x25, [sp, #64]
mov w25, #0xb0 // #176
.Ltmp0:
ldr w20, [x22, #8]
ldr x19, [x22, #16]
cmp w20, #0x0
b.le .Ltmp3
umaddl x20, w20, w25, x19
.Ltmp1:
ldrh w3, [x19, #16]
cmp w3, #0x1
b.ls .Ltmp2  // b.plast
ldrsh w3, [x19, #18]
mov x1, x19
mov x0, x23
cmn w3, #0x1
b.eq .Ltmp2  // b.none
blr x24
orr w21, w21, w0
.Ltmp2:
add x19, x19, #0xb0
cmp x19, x20
b.ne .Ltmp1  // b.any
.Ltmp3:
ldr x22, [x22]
cbnz x22, .Ltmp0
ldr x25, [sp, #64]
mov w0, w21
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x29, x30, [sp], #80
ret