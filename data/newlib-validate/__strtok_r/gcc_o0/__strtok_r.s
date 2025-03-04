__strtok_r:
stp x19, x20, [sp, #-64]!
str x21, [sp, #16]
mov x4, x1
str x2, [sp, #40]
str w3, [sp, #36]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #40]
ldr x0, [x0]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
b .Ltmp11
.Ltmp0:
nop
.Ltmp1:
mov x1, x0
add x0, x1, #0x1
ldrb w1, [x1]
mov w20, w1
mov x21, x4
b .Ltmp4
.Ltmp2:
cmp w20, w19
b.ne .Ltmp4  // b.any
ldr w1, [sp, #36]
cmp w1, #0x0
b.eq .Ltmp3  // b.none
b .Ltmp1
.Ltmp3:
ldr x1, [sp, #40]
str x0, [x1]
sub x1, x0, #0x1
strb wzr, [x1]
sub x0, x0, #0x1
b .Ltmp11
.Ltmp4:
mov x1, x21
add x21, x1, #0x1
ldrb w1, [x1]
mov w19, w1
cmp w19, #0x0
b.ne .Ltmp2  // b.any
cmp w20, #0x0
b.ne .Ltmp5  // b.any
ldr x0, [sp, #40]
str xzr, [x0]
mov x0, #0x0 // #0
b .Ltmp11
.Ltmp5:
sub x1, x0, #0x1
str x1, [sp, #56]
.Ltmp6:
mov x1, x0
add x0, x1, #0x1
ldrb w1, [x1]
mov w20, w1
mov x21, x4
.Ltmp7:
mov x1, x21
add x21, x1, #0x1
ldrb w1, [x1]
mov w19, w1
cmp w19, w20
b.ne .Ltmp10  // b.any
cmp w20, #0x0
b.ne .Ltmp8  // b.any
mov x0, #0x0 // #0
b .Ltmp9
.Ltmp8:
sub x1, x0, #0x1
strb wzr, [x1]
.Ltmp9:
ldr x1, [sp, #40]
str x0, [x1]
ldr x0, [sp, #56]
b .Ltmp11
.Ltmp10:
cmp w19, #0x0
b.ne .Ltmp7  // b.any
b .Ltmp6
.Ltmp11:
ldr x21, [sp, #16]
ldp x19, x20, [sp], #64
ret