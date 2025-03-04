argz_next:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.eq .Ltmp3  // b.none
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
add x0, x0, #0x1
str x0, [sp, #8]
.Ltmp1:
ldr x0, [sp, #8]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #8]
add x0, x0, #0x1
str x0, [sp, #8]
ldr x1, [sp, #24]
ldr x0, [sp, #16]
add x0, x1, x0
ldr x1, [sp, #8]
cmp x1, x0
b.cc .Ltmp2  // b.lo, b.ul, b.last
mov x0, #0x0 // #0
b .Ltmp5
.Ltmp2:
ldr x0, [sp, #8]
b .Ltmp5
.Ltmp3:
ldr x0, [sp, #16]
cmp x0, #0x0
b.eq .Ltmp4  // b.none
ldr x0, [sp, #24]
b .Ltmp5
.Ltmp4:
mov x0, #0x0 // #0
.Ltmp5:
add sp, sp, #0x20
ret