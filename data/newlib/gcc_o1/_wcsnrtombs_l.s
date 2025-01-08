_wcsnrtombs_l:
stp x29, x30, [sp, #-128]!
mov x29, sp
stp x19, x20, [sp, #16]
stp x21, x22, [sp, #32]
stp x23, x24, [sp, #48]
stp x25, x26, [sp, #64]
stp x27, x28, [sp, #80]
str x0, [sp, #96]
mov x26, x1
mov x27, x2
mov x21, x3
mov x20, x5
mov x28, x6
cmp x1, #0x0
csinv x24, x4, xzr, ne // ne = any
ldr x23, [x2]
mov x25, x1
mov x22, #0x0 // #0
add x19, sp, #0x70
b .Ltmp4
.Ltmp0:
mov w0, #0x8a // #138
ldr x1, [sp, #96]
str w0, [x1]
str wzr, [x20]
mov x22, #0xffffffffffffffff // #-1
.Ltmp1:
mov x0, x22
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret
.Ltmp2:
ldr x0, [x27]
add x0, x0, #0x4
str x0, [x27]
.Ltmp3:
sub x21, x21, #0x1
ldr w0, [x23], #4
cbz w0, .Ltmp6
mov x22, x5
.Ltmp4:
cmp x24, x22
b.ls .Ltmp1  // b.plast
cbz x21, .Ltmp1
ldp w0, w1, [x20]
stp w0, w1, [sp, #104]
ldr x4, [x28, #224]
mov x3, x20
ldr w2, [x23]
mov x1, x19
ldr x0, [sp, #96]
blr x4
cmn w0, #0x1
b.eq .Ltmp0  // b.none
sxtw x3, w0
add x5, x3, x22
cmp x5, x24
b.hi .Ltmp8  // b.pmore
cbz x26, .Ltmp3
cmp w0, #0x0
b.le .Ltmp2
mov x1, #0x1 // #1
sub x4, x25, #0x1
.Ltmp5:
add x2, x1, x19
ldurb w2, [x2, #-1]
strb w2, [x4, x1]
cmp x3, x1
add x1, x1, #0x1
b.ne .Ltmp5  // b.any
add x25, x25, #0x1
sub w0, w0, #0x1
add x25, x25, x0
b .Ltmp2
.Ltmp6:
cbz x26, .Ltmp7
str xzr, [x27]
.Ltmp7:
str wzr, [x20]
sub x22, x5, #0x1
b .Ltmp1
.Ltmp8:
ldr w0, [sp, #104]
ldr w1, [sp, #108]
stp w0, w1, [x20]
b .Ltmp1