timingsafe_memcmp:
sub sp, sp, #0x50
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #56]
ldr x0, [sp, #16]
str x0, [sp, #48]
str wzr, [sp, #68]
str wzr, [sp, #64]
str xzr, [sp, #72]
b .Ltmp1
.Ltmp0:
ldr x1, [sp, #56]
ldr x0, [sp, #72]
add x0, x1, x0
ldrb w0, [x0]
mov w2, w0
ldr x1, [sp, #48]
ldr x0, [sp, #72]
add x0, x1, x0
ldrb w0, [x0]
sub w0, w2, w0
asr w0, w0, #8
str w0, [sp, #44]
ldr x1, [sp, #48]
ldr x0, [sp, #72]
add x0, x1, x0
ldrb w0, [x0]
mov w2, w0
ldr x1, [sp, #56]
ldr x0, [sp, #72]
add x0, x1, x0
ldrb w0, [x0]
sub w0, w2, w0
asr w0, w0, #8
str w0, [sp, #40]
ldr w1, [sp, #44]
ldr w0, [sp, #40]
sub w0, w1, w0
str w0, [sp, #36]
ldr w0, [sp, #64]
mvn w1, w0
ldr w0, [sp, #36]
and w0, w1, w0
ldr w1, [sp, #68]
orr w0, w1, w0
str w0, [sp, #68]
ldr w1, [sp, #44]
ldr w0, [sp, #40]
orr w0, w1, w0
ldr w1, [sp, #64]
orr w0, w1, w0
str w0, [sp, #64]
ldr x0, [sp, #72]
add x0, x0, #0x1
str x0, [sp, #72]
.Ltmp1:
ldr x1, [sp, #72]
ldr x0, [sp, #8]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldr w0, [sp, #68]
add sp, sp, #0x50
ret