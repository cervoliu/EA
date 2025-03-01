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
mov x20, x6
mov x19, x5
mov x26, x1
mov x25, x4
mov x22, x3
mov x24, x2
mov x21, x0
cbz x1, .Ltmp1
cbnz x25, .Ltmp1
mov x23, xzr
.Ltmp0:
mov x0, x23
ldr d8, [sp, #16]
ldp x20, x19, [sp, #112]
ldp x22, x21, [sp, #96]
ldp x24, x23, [sp, #80]
ldp x26, x25, [sp, #64]
ldp x28, x27, [sp, #48]
ldp x29, x30, [sp, #32]
add sp, sp, #0x80
ret
.Ltmp1:
ldr x27, [x24]
cbz x26, .Ltmp9
add x8, sp, #0x4
mov x28, xzr
add x8, x8, #0x10
stur x8, [x29, #-8]
.Ltmp2:
cbz x22, .Ltmp12
ldr x8, [x20, #224]
add x1, sp, #0x4
ldr w2, [x27]
mov x0, x21
mov x3, x19
ldr d8, [x19]
blr x8
cmn w0, #0x1
b.eq .Ltmp11  // b.none
add x23, x28, w0, sxtw
cmp x23, x25
b.hi .Ltmp13  // b.pmore
cmp w0, #0x1
b.lt .Ltmp4  // b.tstop
mov x10, xzr
mov w9, w0
cmp w0, #0x20
b.cc .Ltmp5  // b.lo, b.ul, b.last
add x8, sp, #0x4
sub x8, x26, x8
cmp x8, #0x20
b.cc .Ltmp5  // b.lo, b.ul, b.last
and x10, x9, #0xffffffe0
add x11, x26, #0x10
add x8, x26, x10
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
mov x8, x26
b .Ltmp8
.Ltmp5:
mov x8, x26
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
ldr x9, [x24]
ldr w10, [x27]
add x9, x9, #0x4
str x9, [x24]
cbz w10, .Ltmp14
sub x22, x22, #0x1
add x27, x27, #0x4
mov x28, x23
mov x26, x8
cmp x23, x25
b.cc .Ltmp2  // b.lo, b.ul, b.last
b .Ltmp0
.Ltmp9:
mov x23, xzr
.Ltmp10:
cbz x22, .Ltmp0
ldr x8, [x20, #224]
add x1, sp, #0x4
ldr w2, [x27]
mov x0, x21
mov x3, x19
blr x8
cmn w0, #0x1
b.eq .Ltmp11  // b.none
ldr w8, [x27]
add x23, x23, w0, sxtw
cbz w8, .Ltmp15
add x27, x27, #0x4
sub x22, x22, #0x1
cmn x23, #0x1
b.ne .Ltmp10  // b.any
b .Ltmp0
.Ltmp11:
mov w8, #0x8a // #138
mov x23, #0xffffffffffffffff // #-1
str wzr, [x19]
str w8, [x21]
b .Ltmp0
.Ltmp12:
mov x23, x28
b .Ltmp0
.Ltmp13:
mov x23, x28
str d8, [x19]
b .Ltmp0
.Ltmp14:
str xzr, [x24]
.Ltmp15:
sub x23, x23, #0x1
str wzr, [x19]
b .Ltmp0