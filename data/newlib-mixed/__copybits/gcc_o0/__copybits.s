__copybits:
sub sp, sp, #0x40
str x0, [sp, #24]
str w1, [sp, #20]
str x2, [sp, #8]
ldr w0, [sp, #20]
sub w0, w0, #0x1
asr w0, w0, #5
sxtw x0, w0
add x0, x0, #0x1
lsl x0, x0, #2
ldr x1, [sp, #24]
add x0, x1, x0
str x0, [sp, #48]
ldr x0, [sp, #8]
add x0, x0, #0x18
str x0, [sp, #56]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
sxtw x0, w0
lsl x0, x0, #2
ldr x1, [sp, #56]
add x0, x1, x0
str x0, [sp, #40]
b .Ltmp1
.Ltmp0:
ldr x1, [sp, #56]
add x0, x1, #0x4
str x0, [sp, #56]
ldr x0, [sp, #24]
add x2, x0, #0x4
str x2, [sp, #24]
ldr w1, [x1]
str w1, [x0]
.Ltmp1:
ldr x1, [sp, #56]
ldr x0, [sp, #40]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #24]
add x1, x0, #0x4
str x1, [sp, #24]
str wzr, [x0]
.Ltmp3:
ldr x1, [sp, #24]
ldr x0, [sp, #48]
cmp x1, x0
b.cc .Ltmp2  // b.lo, b.ul, b.last
nop
nop
add sp, sp, #0x40
ret