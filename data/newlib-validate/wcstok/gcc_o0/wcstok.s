wcstok:
stp x19, x20, [sp, #-64]!
str x21, [sp, #16]
mov x3, x1
str x2, [sp, #40]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #40]
ldr x0, [x0]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
b .Ltmp10
.Ltmp0:
nop
.Ltmp1:
mov x1, x0
add x0, x1, #0x4
ldr w1, [x1]
mov w20, w1
mov x21, x3
b .Ltmp3
.Ltmp2:
cmp w20, w19
b.ne .Ltmp3  // b.any
b .Ltmp1
.Ltmp3:
mov x1, x21
add x21, x1, #0x4
ldr w1, [x1]
mov w19, w1
cmp w19, #0x0
b.ne .Ltmp2  // b.any
cmp w20, #0x0
b.ne .Ltmp4  // b.any
ldr x0, [sp, #40]
str xzr, [x0]
mov x0, #0x0 // #0
b .Ltmp10
.Ltmp4:
sub x1, x0, #0x4
str x1, [sp, #56]
.Ltmp5:
mov x1, x0
add x0, x1, #0x4
ldr w1, [x1]
mov w20, w1
mov x21, x3
.Ltmp6:
mov x1, x21
add x21, x1, #0x4
ldr w1, [x1]
mov w19, w1
cmp w19, w20
b.ne .Ltmp9  // b.any
cmp w20, #0x0
b.ne .Ltmp7  // b.any
mov x0, #0x0 // #0
b .Ltmp8
.Ltmp7:
sub x1, x0, #0x4
str wzr, [x1]
.Ltmp8:
ldr x1, [sp, #40]
str x0, [x1]
ldr x0, [sp, #56]
b .Ltmp10
.Ltmp9:
cmp w19, #0x0
b.ne .Ltmp6  // b.any
b .Ltmp5
.Ltmp10:
ldr x21, [sp, #16]
ldp x19, x20, [sp], #64
ret