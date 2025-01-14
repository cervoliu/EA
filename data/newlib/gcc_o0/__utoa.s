__utoa:
.Ltmp0:
sub sp, sp, #0x50
str w0, [sp, #12]
str x1, [sp]
str w2, [sp, #8]
adrp x0, .Ltmp0
add x1, x0, #0x0
add x0, sp, #0x18
ldr q30, [x1]
ldr q31, [x1, #16]
ldur x1, [x1, #29]
str q30, [x0]
str q31, [x0, #16]
stur x1, [x0, #29]
ldr w0, [sp, #8]
cmp w0, #0x1
b.le .Ltmp1
ldr w0, [sp, #8]
cmp w0, #0x24
b.le .Ltmp2
.Ltmp1:
ldr x0, [sp]
strb wzr, [x0]
mov x0, #0x0 // #0
b .Ltmp6
.Ltmp2:
str wzr, [sp, #76]
.Ltmp3:
ldr w1, [sp, #8]
ldr w0, [sp, #12]
udiv w2, w0, w1
mul w1, w2, w1
sub w0, w0, w1
str w0, [sp, #68]
ldr w0, [sp, #76]
add w1, w0, #0x1
str w1, [sp, #76]
sxtw x0, w0
ldr x1, [sp]
add x0, x1, x0
ldr w1, [sp, #68]
add x2, sp, #0x18
ldrb w1, [x2, x1]
strb w1, [x0]
ldr w0, [sp, #8]
ldr w1, [sp, #12]
udiv w0, w1, w0
str w0, [sp, #12]
ldr w0, [sp, #12]
cmp w0, #0x0
b.ne .Ltmp3  // b.any
ldrsw x0, [sp, #76]
ldr x1, [sp]
add x0, x1, x0
strb wzr, [x0]
str wzr, [sp, #72]
ldr w0, [sp, #76]
sub w0, w0, #0x1
str w0, [sp, #76]
b .Ltmp5
.Ltmp4:
ldrsw x0, [sp, #72]
ldr x1, [sp]
add x0, x1, x0
ldrb w0, [x0]
strb w0, [sp, #67]
ldrsw x0, [sp, #76]
ldr x1, [sp]
add x1, x1, x0
ldrsw x0, [sp, #72]
ldr x2, [sp]
add x0, x2, x0
ldrb w1, [x1]
strb w1, [x0]
ldrsw x0, [sp, #76]
ldr x1, [sp]
add x0, x1, x0
ldrb w1, [sp, #67]
strb w1, [x0]
ldr w0, [sp, #72]
add w0, w0, #0x1
str w0, [sp, #72]
ldr w0, [sp, #76]
sub w0, w0, #0x1
str w0, [sp, #76]
.Ltmp5:
ldr w1, [sp, #72]
ldr w0, [sp, #76]
cmp w1, w0
b.lt .Ltmp4  // b.tstop
ldr x0, [sp]
.Ltmp6:
add sp, sp, #0x50
ret