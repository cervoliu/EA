_wcsnrtombs_l:
stp x29, x30, [sp, #-128]!
cmp x1, #0x0
mov x29, sp
stp x19, x20, [sp, #16]
mov x19, x1
csinv x20, x4, xzr, ne // ne = any
stp x21, x22, [sp, #32]
mov x21, x1
add x22, sp, #0x70
stp x23, x24, [sp, #48]
mov x23, x3
mov x24, #0x0 // #0
stp x25, x26, [sp, #64]
mov x25, x6
stp x27, x28, [sp, #80]
mov x27, x2
mov x28, x5
ldr x26, [x2]
str x0, [sp, #96]
b .Ltmp2
.Ltmp0:
ldr w0, [x26], #4
sub x23, x23, #0x1
cbz w0, .Ltmp5
.Ltmp1:
mov x24, x11
.Ltmp2:
cmp x20, x24
b.ls .Ltmp7  // b.plast
cbz x23, .Ltmp7
ldr x0, [x28]
str x0, [sp, #104]
ldr x0, [sp, #96]
mov x3, x28
ldr x5, [x25, #224]
mov x1, x22
ldr w2, [x26]
blr x5
cmn w0, #0x1
b.eq .Ltmp8  // b.none
sxtw x10, w0
add x11, x10, x24
cmp x11, x20
b.hi .Ltmp9  // b.pmore
cbz x19, .Ltmp0
cmp w0, #0x0
b.le .Ltmp4
sub x1, x21, #0x1
mov x7, #0x1 // #1
nop
nop
.Ltmp3:
add x9, x22, x7
cmp x10, x7
ldurb w9, [x9, #-1]
strb w9, [x1, x7]
add x7, x7, #0x1
b.ne .Ltmp3  // b.any
add x21, x21, #0x1
sub w0, w0, #0x1
add x21, x21, x0
.Ltmp4:
ldr x0, [x27]
sub x23, x23, #0x1
add x0, x0, #0x4
str x0, [x27]
ldr w0, [x26], #4
cbnz w0, .Ltmp1
.Ltmp5:
cbz x19, .Ltmp6
str xzr, [x27]
.Ltmp6:
sub x24, x11, #0x1
str wzr, [x28]
.Ltmp7:
ldp x19, x20, [sp, #16]
mov x0, x24
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret
.Ltmp8:
ldr x1, [sp, #96]
mov w0, #0x8a // #138
mov x24, #0xffffffffffffffff // #-1
str w0, [x1]
mov x0, x24
str wzr, [x28]
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret
.Ltmp9:
ldr x0, [sp, #104]
str x0, [x28]
mov x0, x24
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret