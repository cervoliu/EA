bsearch:
stp x29, x30, [sp, #-80]!
mov x29, sp
stp x25, x26, [sp, #64]
cmp x2, #0x0
ccmp x3, #0x0, #0x4, ne // ne = any
b.eq .Ltmp5  // b.none
stp x19, x20, [sp, #16]
stp x21, x22, [sp, #32]
stp x23, x24, [sp, #48]
mov x23, x0
mov x24, x1
mov x20, x2
mov x22, x3
mov x25, x4
mov x21, #0x0 // #0
b .Ltmp2
.Ltmp0:
mov x20, x19
.Ltmp1:
cmp x21, x20
b.cs .Ltmp3  // b.hs, b.nlast
.Ltmp2:
add x19, x21, x20
lsr x19, x19, #1
madd x26, x22, x19, x24
mov x1, x26
mov x0, x23
blr x25
tbnz w0, #31, .Ltmp0
cmp w0, #0x0
b.le .Ltmp6
add x21, x19, #0x1
b .Ltmp1
.Ltmp3:
mov x26, #0x0 // #0
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
.Ltmp4:
mov x0, x26
ldp x25, x26, [sp, #64]
ldp x29, x30, [sp], #80
ret
.Ltmp5:
mov x26, #0x0 // #0
b .Ltmp4
.Ltmp6:
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
b .Ltmp4