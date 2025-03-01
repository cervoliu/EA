_wcsnrtombs_l:
sub sp, sp, #0x90
stp x29, x30, [sp, #48]
stp x28, x27, [sp, #64]
stp x26, x25, [sp, #80]
stp x24, x23, [sp, #96]
stp x22, x21, [sp, #112]
stp x20, x19, [sp, #128]
add x29, sp, #0x30
cmp x1, #0x0
mov x19, x6
mov x20, x5
mov x22, x1
mov x23, x3
mov x24, x0
mov x25, xzr
csinv x26, x4, xzr, ne // ne = any
ldr x27, [x2]
stp x2, x1, [sp, #8]
b .Ltmp2
.Ltmp0:
mov x8, #0xffffffffffffffff // #-1
mov w10, #0x8a // #138
mov w9, wzr
str wzr, [x20]
str x8, [sp, #24]
mov x8, x25
str w10, [x24]
.Ltmp1:
mov x25, x8
tbz w9, #0, .Ltmp10
.Ltmp2:
cmp x25, x26
b.cs .Ltmp9  // b.hs, b.nlast
cbz x23, .Ltmp9
ldp w28, w21, [x20]
ldr x8, [x19, #224]
sub x1, x29, #0xc
ldr w2, [x27]
mov x0, x24
mov x3, x20
sub x23, x23, #0x1
blr x8
cmn w0, #0x1
b.eq .Ltmp0  // b.none
add x8, x25, w0, sxtw
cmp x8, x26
b.ls .Ltmp3  // b.plast
mov x26, xzr
mov w9, #0x1 // #1
mov x8, x25
stp w28, w21, [x20]
b .Ltmp1
.Ltmp3:
ldr x9, [sp, #16]
cbz x9, .Ltmp6
cmp w0, #0x1
b.lt .Ltmp5  // b.tstop
mov w9, w0
sub x10, x29, #0xc
.Ltmp4:
ldrb w11, [x10], #1
subs x9, x9, #0x1
strb w11, [x22], #1
b.ne .Ltmp4  // b.any
.Ltmp5:
ldr x10, [sp, #8]
ldr x9, [x10]
add x9, x9, #0x4
str x9, [x10]
.Ltmp6:
ldr w9, [x27], #4
cbz w9, .Ltmp7
mov w9, #0x1 // #1
b .Ltmp1
.Ltmp7:
ldr x9, [sp, #16]
cbz x9, .Ltmp8
ldr x9, [sp, #8]
str xzr, [x9]
.Ltmp8:
sub x10, x8, #0x1
mov w9, wzr
str wzr, [x20]
str x10, [sp, #24]
b .Ltmp1
.Ltmp9:
str x25, [sp, #24]
.Ltmp10:
ldp x20, x19, [sp, #128]
ldp x22, x21, [sp, #112]
ldp x24, x23, [sp, #96]
ldp x26, x25, [sp, #80]
ldp x28, x27, [sp, #64]
ldp x29, x30, [sp, #48]
ldr x0, [sp, #24]
add sp, sp, #0x90
ret