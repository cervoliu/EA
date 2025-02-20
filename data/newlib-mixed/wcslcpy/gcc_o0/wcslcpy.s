wcslcpy:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #16]
str x0, [sp, #32]
ldr x0, [sp, #8]
str x0, [sp, #40]
ldr x0, [sp, #40]
cmp x0, #0x0
b.eq .Ltmp3  // b.none
b .Ltmp1
.Ltmp0:
ldr x1, [sp, #16]
add x0, x1, #0x4
str x0, [sp, #16]
ldr x0, [sp, #24]
add x2, x0, #0x4
str x2, [sp, #24]
ldr w1, [x1]
str w1, [x0]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp2  // b.none
.Ltmp1:
ldr x0, [sp, #40]
sub x0, x0, #0x1
str x0, [sp, #40]
ldr x0, [sp, #40]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp3
.Ltmp2:
nop
.Ltmp3:
ldr x0, [sp, #40]
cmp x0, #0x0
b.ne .Ltmp6  // b.any
ldr x0, [sp, #8]
cmp x0, #0x0
b.eq .Ltmp4  // b.none
ldr x0, [sp, #24]
str wzr, [x0]
.Ltmp4:
nop
.Ltmp5:
ldr x0, [sp, #16]
add x1, x0, #0x4
str x1, [sp, #16]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp5  // b.any
.Ltmp6:
ldr x1, [sp, #16]
ldr x0, [sp, #32]
sub x0, x1, x0
asr x0, x0, #2
sub x0, x0, #0x1
add sp, sp, #0x30
ret