_malloc_usable_size_r:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
b .Ltmp3
.Ltmp0:
ldr x0, [sp]
sub x0, x0, #0x10
str x0, [sp, #24]
ldr x0, [sp, #24]
ldr x0, [x0, #8]
and x0, x0, #0x2
cmp x0, #0x0
b.ne .Ltmp2  // b.any
ldr x0, [sp, #24]
ldr x0, [x0, #8]
and x0, x0, #0xfffffffffffffffe
ldr x1, [sp, #24]
add x0, x1, x0
ldr x0, [x0, #8]
and x0, x0, #0x1
cmp x0, #0x0
b.ne .Ltmp1  // b.any
mov x0, #0x0 // #0
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #24]
ldr x0, [x0, #8]
and x0, x0, #0xfffffffffffffffc
sub x0, x0, #0x8
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #24]
ldr x0, [x0, #8]
and x0, x0, #0xfffffffffffffffc
sub x0, x0, #0x10
.Ltmp3:
add sp, sp, #0x20
ret