bsearch:
stp x29, x30, [sp, #-80]!
cmp x2, #0x0
ccmp x3, #0x0, #0x4, ne // ne = any
mov x29, sp
stp x21, x22, [sp, #32]
b.eq .Ltmp3  // b.none
mov x21, #0x0 // #0
stp x19, x20, [sp, #16]
mov x20, x2
stp x23, x24, [sp, #48]
mov x23, x3
mov x24, x0
stp x25, x26, [sp, #64]
mov x25, x1
mov x26, x4
b .Ltmp1
.Ltmp0:
b.eq .Ltmp4  // b.none
add x21, x19, #0x1
cmp x20, x21
b.ls .Ltmp2  // b.plast
.Ltmp1:
add x19, x21, x20
mov x0, x24
lsr x19, x19, #1
madd x22, x23, x19, x25
mov x1, x22
blr x26
cmp w0, #0x0
b.ge .Ltmp0  // b.tcont
mov x20, x19
cmp x20, x21
b.hi .Ltmp1  // b.pmore
.Ltmp2:
ldp x19, x20, [sp, #16]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
.Ltmp3:
mov x22, #0x0 // #0
mov x0, x22
ldp x21, x22, [sp, #32]
ldp x29, x30, [sp], #80
ret
.Ltmp4:
mov x0, x22
ldp x19, x20, [sp, #16]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x21, x22, [sp, #32]
ldp x29, x30, [sp], #80
ret