_buf_findstr:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str wzr, [sp, #44]
str wzr, [sp, #40]
str wzr, [sp, #44]
b .Ltmp5
.Ltmp0:
ldr x0, [sp, #24]
ldrb w1, [x0]
ldr x0, [sp, #16]
ldr x2, [x0]
ldrsw x0, [sp, #44]
add x0, x2, x0
ldrb w0, [x0]
cmp w1, w0
b.ne .Ltmp4  // b.any
ldr w0, [sp, #44]
str w0, [sp, #40]
b .Ltmp2
.Ltmp1:
ldr w0, [sp, #40]
add w0, w0, #0x1
str w0, [sp, #40]
.Ltmp2:
ldr w1, [sp, #40]
ldr w0, [sp, #44]
sub w0, w1, w0
sxtw x0, w0
ldr x1, [sp, #24]
add x0, x1, x0
ldrb w0, [x0]
cmp w0, #0x0
b.eq .Ltmp3  // b.none
ldr w1, [sp, #40]
ldr w0, [sp, #44]
sub w0, w1, w0
sxtw x0, w0
ldr x1, [sp, #24]
add x0, x1, x0
ldrb w1, [x0]
ldr x0, [sp, #16]
ldr x2, [x0]
ldrsw x0, [sp, #40]
add x0, x2, x0
ldrb w0, [x0]
cmp w1, w0
b.eq .Ltmp1  // b.none
.Ltmp3:
ldr w1, [sp, #40]
ldr w0, [sp, #44]
sub w0, w1, w0
sxtw x0, w0
ldr x1, [sp, #24]
add x0, x1, x0
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp4  // b.any
ldr x0, [sp, #16]
ldr x1, [x0]
ldrsw x0, [sp, #40]
add x1, x1, x0
ldr x0, [sp, #16]
str x1, [x0]
ldr x0, [sp, #8]
ldr x1, [x0]
ldrsw x0, [sp, #40]
sub x1, x1, x0
ldr x0, [sp, #8]
str x1, [x0]
mov w0, #0x1 // #1
b .Ltmp7
.Ltmp4:
ldr w0, [sp, #44]
add w0, w0, #0x1
str w0, [sp, #44]
.Ltmp5:
ldrsw x1, [sp, #44]
ldr x0, [sp, #8]
ldr x0, [x0]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldrsw x1, [sp, #44]
ldr x0, [sp, #8]
ldr x0, [x0]
cmp x1, x0
b.ne .Ltmp6  // b.any
ldr x0, [sp, #16]
ldr x1, [x0]
ldr x0, [sp, #8]
ldr x0, [x0]
add x1, x1, x0
ldr x0, [sp, #16]
str x1, [x0]
ldr x0, [sp, #8]
str xzr, [x0]
.Ltmp6:
mov w0, #0x0 // #0
.Ltmp7:
add sp, sp, #0x30
ret