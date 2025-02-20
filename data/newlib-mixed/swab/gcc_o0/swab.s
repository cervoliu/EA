swab:
sub sp, sp, #0x40
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #48]
ldr x0, [sp, #16]
str x0, [sp, #40]
mov x0, #0x1 // #1
str x0, [sp, #56]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #56]
ldr x1, [sp, #48]
add x0, x1, x0
ldrb w0, [x0]
strb w0, [sp, #39]
ldr x0, [sp, #56]
sub x0, x0, #0x1
ldr x1, [sp, #48]
add x0, x1, x0
ldrb w0, [x0]
strb w0, [sp, #38]
ldr x0, [sp, #56]
sub x0, x0, #0x1
ldr x1, [sp, #40]
add x0, x1, x0
ldrb w1, [sp, #39]
strb w1, [x0]
ldr x0, [sp, #56]
ldr x1, [sp, #40]
add x0, x1, x0
ldrb w1, [sp, #38]
strb w1, [x0]
ldr x0, [sp, #56]
add x0, x0, #0x2
str x0, [sp, #56]
.Ltmp1:
ldr x1, [sp, #56]
ldr x0, [sp, #8]
cmp x1, x0
b.lt .Ltmp0  // b.tstop
ldr x1, [sp, #56]
ldr x0, [sp, #8]
cmp x1, x0
b.ne .Ltmp2  // b.any
ldr x0, [sp, #56]
sub x0, x0, #0x1
ldr x1, [sp, #40]
add x0, x1, x0
strb wzr, [x0]
.Ltmp2:
nop
add sp, sp, #0x40
ret