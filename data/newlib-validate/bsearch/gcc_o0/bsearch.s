bsearch:
stp x29, x30, [sp, #-112]!
mov x29, sp
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
str x3, [sp, #32]
str x4, [sp, #24]
str xzr, [sp, #104]
ldr x0, [sp, #40]
str x0, [sp, #96]
ldr x0, [sp, #40]
cmp x0, #0x0
b.eq .Ltmp0  // b.none
ldr x0, [sp, #32]
cmp x0, #0x0
b.ne .Ltmp4  // b.any
.Ltmp0:
mov x0, #0x0 // #0
b .Ltmp5
.Ltmp1:
ldr x1, [sp, #104]
ldr x0, [sp, #96]
add x0, x1, x0
lsr x0, x0, #1
str x0, [sp, #88]
ldr x1, [sp, #88]
ldr x0, [sp, #32]
mul x0, x1, x0
ldr x1, [sp, #48]
add x0, x1, x0
str x0, [sp, #80]
ldr x2, [sp, #24]
ldr x1, [sp, #80]
ldr x0, [sp, #56]
blr x2
str w0, [sp, #76]
ldr w0, [sp, #76]
cmp w0, #0x0
b.ge .Ltmp2  // b.tcont
ldr x0, [sp, #88]
str x0, [sp, #96]
b .Ltmp4
.Ltmp2:
ldr w0, [sp, #76]
cmp w0, #0x0
b.le .Ltmp3
ldr x0, [sp, #88]
add x0, x0, #0x1
str x0, [sp, #104]
b .Ltmp4
.Ltmp3:
ldr x0, [sp, #80]
b .Ltmp5
.Ltmp4:
ldr x1, [sp, #104]
ldr x0, [sp, #96]
cmp x1, x0
b.cc .Ltmp1  // b.lo, b.ul, b.last
mov x0, #0x0 // #0
.Ltmp5:
ldp x29, x30, [sp], #112
ret