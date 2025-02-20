_wcsnrtombs_l:
stp x29, x30, [sp, #-128]!
cmp x1, #0x0
mov x29, sp
stp x19, x20, [sp, #16]
mov x19, x3
mov x20, #0x0 // #0
stp x21, x22, [sp, #32]
mov x22, x1
mov x21, x1
stp x23, x24, [sp, #48]
mov x23, x6
stp x25, x26, [sp, #64]
mov x25, x2
mov x26, x5
stp x27, x28, [sp, #80]
csinv x28, x4, xzr, ne // ne = any
add x27, sp, #0x70
ldr x24, [x2]
str x0, [sp, #96]
b .Ltmp2
.Ltmp0:
ldr w0, [x24], #4
sub x19, x19, #0x1
cbz w0, .Ltmp6
.Ltmp1:
mov x20, x8
.Ltmp2:
cmp x28, x20
b.ls .Ltmp8  // b.plast
cbz x19, .Ltmp8
ldr x0, [x26]
str x0, [sp, #104]
ldr x0, [sp, #96]
mov x3, x26
ldr x4, [x23, #224]
mov x1, x27
ldr w2, [x24]
blr x4
cmn w0, #0x1
b.eq .Ltmp10  // b.none
add x8, x20, w0, sxtw
cmp x8, x28
b.hi .Ltmp11  // b.pmore
cbz x22, .Ltmp0
cmp w0, #0x0
b.le .Ltmp5
sub w1, w0, #0x1
cmp w1, #0x6
b.ls .Ltmp9  // b.plast
ldr d31, [sp, #112]
and x7, x0, #0xfffffff8
and w9, w0, #0xfffffff8
add x7, x21, x7
str d31, [x21]
cmp w0, w9
b.eq .Ltmp4  // b.none
.Ltmp3:
ldrb w3, [x27, w9, sxtw]
add w2, w9, #0x1
strb w3, [x7]
cmp w0, w2
b.le .Ltmp4
ldrb w3, [x27, w2, sxtw]
add w2, w9, #0x2
strb w3, [x7, #1]
cmp w0, w2
b.le .Ltmp4
ldrb w2, [x27, w2, sxtw]
add w9, w9, #0x3
strb w2, [x7, #2]
cmp w0, w9
b.le .Ltmp4
ldrb w2, [x27, w9, sxtw]
strb w2, [x7, #3]
cmp w0, #0x4
b.eq .Ltmp4  // b.none
ldrb w2, [sp, #116]
strb w2, [x7, #4]
cmp w0, #0x5
b.eq .Ltmp4  // b.none
ldrb w2, [sp, #117]
strb w2, [x7, #5]
cmp w0, #0x6
b.eq .Ltmp4  // b.none
ldrb w0, [sp, #118]
strb w0, [x7, #6]
.Ltmp4:
add x21, x21, #0x1
add x21, x21, w1, uxtw
.Ltmp5:
ldr x0, [x25]
sub x19, x19, #0x1
add x0, x0, #0x4
str x0, [x25]
ldr w0, [x24], #4
cbnz w0, .Ltmp1
.Ltmp6:
cbz x22, .Ltmp7
str xzr, [x25]
.Ltmp7:
sub x20, x8, #0x1
str wzr, [x26]
.Ltmp8:
ldp x21, x22, [sp, #32]
mov x0, x20
ldp x19, x20, [sp, #16]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret
.Ltmp9:
mov x7, x21
mov w9, #0x0 // #0
b .Ltmp3
.Ltmp10:
ldr x1, [sp, #96]
mov w0, #0x8a // #138
mov x20, #0xffffffffffffffff // #-1
str w0, [x1]
mov x0, x20
str wzr, [x26]
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret
.Ltmp11:
ldr x0, [sp, #104]
str x0, [x26]
mov x0, x20
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #128
ret