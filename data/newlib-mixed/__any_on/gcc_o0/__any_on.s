__any_on:
sub sp, sp, #0x40
str x0, [sp, #8]
str w1, [sp, #4]
ldr x0, [sp, #8]
add x0, x0, #0x18
str x0, [sp, #48]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
str w0, [sp, #44]
ldr w0, [sp, #4]
asr w0, w0, #5
str w0, [sp, #60]
ldr w1, [sp, #60]
ldr w0, [sp, #44]
cmp w1, w0
b.le .Ltmp0
ldr w0, [sp, #44]
str w0, [sp, #60]
b .Ltmp1
.Ltmp0:
ldr w1, [sp, #60]
ldr w0, [sp, #44]
cmp w1, w0
b.ge .Ltmp1  // b.tcont
ldr w0, [sp, #4]
and w0, w0, #0x1f
str w0, [sp, #4]
ldr w0, [sp, #4]
cmp w0, #0x0
b.eq .Ltmp1  // b.none
ldrsw x0, [sp, #60]
lsl x0, x0, #2
ldr x1, [sp, #48]
add x0, x1, x0
ldr w0, [x0]
str w0, [sp, #40]
ldr w0, [sp, #40]
str w0, [sp, #36]
ldr w0, [sp, #4]
ldr w1, [sp, #36]
lsr w0, w1, w0
str w0, [sp, #36]
ldr w0, [sp, #4]
ldr w1, [sp, #36]
lsl w0, w1, w0
str w0, [sp, #36]
ldr w1, [sp, #36]
ldr w0, [sp, #40]
cmp w1, w0
b.eq .Ltmp1  // b.none
mov w0, #0x1 // #1
b .Ltmp4
.Ltmp1:
ldr x0, [sp, #48]
str x0, [sp, #24]
ldrsw x0, [sp, #60]
lsl x0, x0, #2
ldr x1, [sp, #48]
add x0, x1, x0
str x0, [sp, #48]
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #48]
sub x0, x0, #0x4
str x0, [sp, #48]
ldr x0, [sp, #48]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp3  // b.none
mov w0, #0x1 // #1
b .Ltmp4
.Ltmp3:
ldr x1, [sp, #48]
ldr x0, [sp, #24]
cmp x1, x0
b.hi .Ltmp2  // b.pmore
mov w0, #0x0 // #0
.Ltmp4:
add sp, sp, #0x40
ret