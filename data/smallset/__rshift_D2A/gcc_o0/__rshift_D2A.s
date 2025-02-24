__rshift_D2A:
sub sp, sp, #0x30
str x0, [sp, #8]
str w1, [sp, #4]
ldr x0, [sp, #8]
add x0, x0, #0x18
str x0, [sp, #32]
ldr x0, [sp, #32]
str x0, [sp, #40]
ldr w0, [sp, #4]
asr w0, w0, #5
str w0, [sp, #24]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
ldr w1, [sp, #24]
cmp w1, w0
b.ge .Ltmp4  // b.tcont
ldr x0, [sp, #8]
ldr w0, [x0, #20]
sxtw x0, w0
lsl x0, x0, #2
ldr x1, [sp, #40]
add x0, x1, x0
str x0, [sp, #16]
ldrsw x0, [sp, #24]
lsl x0, x0, #2
ldr x1, [sp, #40]
add x0, x1, x0
str x0, [sp, #40]
ldr w0, [sp, #4]
and w0, w0, #0x1f
str w0, [sp, #4]
ldr w0, [sp, #4]
cmp w0, #0x0
b.eq .Ltmp3  // b.none
mov w1, #0x20 // #32
ldr w0, [sp, #4]
sub w0, w1, w0
str w0, [sp, #24]
ldr x0, [sp, #40]
add x1, x0, #0x4
str x1, [sp, #40]
ldr w1, [x0]
ldr w0, [sp, #4]
lsr w0, w1, w0
str w0, [sp, #28]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #40]
ldr w1, [x0]
ldr w0, [sp, #24]
lsl w2, w1, w0
ldr x0, [sp, #32]
add x1, x0, #0x4
str x1, [sp, #32]
ldr w1, [sp, #28]
orr w1, w2, w1
str w1, [x0]
ldr x0, [sp, #40]
add x1, x0, #0x4
str x1, [sp, #40]
ldr w1, [x0]
ldr w0, [sp, #4]
lsr w0, w1, w0
str w0, [sp, #28]
.Ltmp1:
ldr x1, [sp, #40]
ldr x0, [sp, #16]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldr x0, [sp, #32]
ldr w1, [sp, #28]
str w1, [x0]
ldr x0, [sp, #32]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp4  // b.none
ldr x0, [sp, #32]
add x0, x0, #0x4
str x0, [sp, #32]
b .Ltmp4
.Ltmp2:
ldr x1, [sp, #40]
add x0, x1, #0x4
str x0, [sp, #40]
ldr x0, [sp, #32]
add x2, x0, #0x4
str x2, [sp, #32]
ldr w1, [x1]
str w1, [x0]
.Ltmp3:
ldr x1, [sp, #40]
ldr x0, [sp, #16]
cmp x1, x0
b.cc .Ltmp2  // b.lo, b.ul, b.last
.Ltmp4:
ldr x0, [sp, #8]
add x0, x0, #0x18
ldr x1, [sp, #32]
sub x0, x1, x0
asr x0, x0, #2
mov w1, w0
ldr x0, [sp, #8]
str w1, [x0, #20]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
cmp w0, #0x0
b.ne .Ltmp5  // b.any
ldr x0, [sp, #8]
str wzr, [x0, #24]
.Ltmp5:
nop
add sp, sp, #0x30
ret