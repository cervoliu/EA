_wcsnrtombs_l:
sub sp, sp, #0x80
str d8, [sp, #16]
stp x29, x30, [sp, #32]
stp x28, x27, [sp, #48]
stp x26, x25, [sp, #64]
stp x24, x23, [sp, #80]
stp x22, x21, [sp, #96]
stp x20, x19, [sp, #112]
add x29, sp, #0x20
cmp x1, #0x0
csinv x25, x4, xzr, ne // ne = any
cbz x25, .Ltmp10
add x8, sp, #0x4
mov x20, x6
mov x19, x5
mov x28, x1
mov x23, x3
mov x22, x2
mov x24, x0
mov x27, xzr
ldr x26, [x2]
add x8, x8, #0x10
mov x21, x1
stur x8, [x29, #-8]
b .Ltmp2
.Ltmp0:
ldr w8, [x26]
cbz w8, .Ltmp9
.Ltmp1:
sub x23, x23, #0x1
add x26, x26, #0x4
mov x27, x0
cmp x0, x25
b.cs .Ltmp14  // b.hs, b.nlast
.Ltmp2:
cbz x23, .Ltmp11
ldr x8, [x20, #224]
add x1, sp, #0x4
ldr w2, [x26]
mov x0, x24
mov x3, x19
ldr d8, [x19]
blr x8
cmn w0, #0x1
b.eq .Ltmp12  // b.none
mov w8, w0
add x0, x27, w0, sxtw
cmp x0, x25
b.hi .Ltmp13  // b.pmore
cbz x28, .Ltmp0
cmp w8, #0x1
b.lt .Ltmp4  // b.tstop
mov x10, xzr
mov w9, w8
cmp w8, #0x20
b.cc .Ltmp5  // b.lo, b.ul, b.last
add x8, sp, #0x4
sub x8, x21, x8
cmp x8, #0x20
b.cc .Ltmp5  // b.lo, b.ul, b.last
and x10, x9, #0xffffffe0
add x11, x21, #0x10
add x8, x21, x10
mov x12, x10
ldur x13, [x29, #-8]
.Ltmp3:
ldp q0, q1, [x13, #-16]
add x13, x13, #0x20
subs x12, x12, #0x20
stp q0, q1, [x11, #-16]
add x11, x11, #0x20
b.ne .Ltmp3  // b.any
cmp x10, x9
b.ne .Ltmp6  // b.any
b .Ltmp8
.Ltmp4:
mov x8, x21
b .Ltmp8
.Ltmp5:
mov x8, x21
.Ltmp6:
add x11, sp, #0x4
sub x9, x9, x10
add x11, x11, x10
.Ltmp7:
ldrb w10, [x11], #1
subs x9, x9, #0x1
strb w10, [x8], #1
b.ne .Ltmp7  // b.any
.Ltmp8:
ldr x9, [x22]
mov x21, x8
ldr w10, [x26]
add x9, x9, #0x4
str x9, [x22]
cbnz w10, .Ltmp1
str xzr, [x22]
.Ltmp9:
sub x0, x0, #0x1
str wzr, [x19]
b .Ltmp14
.Ltmp10:
mov x0, xzr
b .Ltmp14
.Ltmp11:
mov x0, x27
b .Ltmp14
.Ltmp12:
mov w8, #0x8a // #138
mov x0, #0xffffffffffffffff // #-1
str wzr, [x19]
str w8, [x24]
b .Ltmp14
.Ltmp13:
mov x0, x27
str d8, [x19]
.Ltmp14:
ldp x20, x19, [sp, #112]
ldp x22, x21, [sp, #96]
ldp x24, x23, [sp, #80]
ldp x26, x25, [sp, #64]
ldp x28, x27, [sp, #48]
ldp x29, x30, [sp, #32]
ldr d8, [sp, #16]
add sp, sp, #0x80
ret