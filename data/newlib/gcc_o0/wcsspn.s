wcsspn:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
str x0, [sp, #24]
b .Ltmp5
.Ltmp0:
ldr x0, [sp]
str x0, [sp, #16]
b .Ltmp2
.Ltmp1:
ldr x0, [sp, #24]
ldr w1, [x0]
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w1, w0
b.eq .Ltmp3  // b.none
ldr x0, [sp, #16]
add x0, x0, #0x4
str x0, [sp, #16]
.Ltmp2:
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
b .Ltmp4
.Ltmp3:
nop
.Ltmp4:
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp6  // b.none
ldr x0, [sp, #24]
add x0, x0, #0x4
str x0, [sp, #24]
.Ltmp5:
ldr x0, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp7
.Ltmp6:
nop
.Ltmp7:
ldr x1, [sp, #24]
ldr x0, [sp, #8]
sub x0, x1, x0
asr x0, x0, #2
add sp, sp, #0x20
ret