__mcmp:
sub sp, sp, #0x40
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
str w0, [sp, #44]
ldr x0, [sp]
ldr w0, [x0, #20]
str w0, [sp, #40]
ldr w1, [sp, #44]
ldr w0, [sp, #40]
sub w0, w1, w0
str w0, [sp, #44]
ldr w0, [sp, #44]
cmp w0, #0x0
b.eq .Ltmp0  // b.none
ldr w0, [sp, #44]
b .Ltmp5
.Ltmp0:
ldr x0, [sp, #8]
add x0, x0, #0x18
str x0, [sp, #32]
ldrsw x0, [sp, #40]
lsl x0, x0, #2
ldr x1, [sp, #32]
add x0, x1, x0
str x0, [sp, #56]
ldr x0, [sp]
add x0, x0, #0x18
str x0, [sp, #24]
ldrsw x0, [sp, #40]
lsl x0, x0, #2
ldr x1, [sp, #24]
add x0, x1, x0
str x0, [sp, #48]
.Ltmp1:
ldr x0, [sp, #56]
sub x0, x0, #0x4
str x0, [sp, #56]
ldr x0, [sp, #56]
ldr w1, [x0]
ldr x0, [sp, #48]
sub x0, x0, #0x4
str x0, [sp, #48]
ldr x0, [sp, #48]
ldr w0, [x0]
cmp w1, w0
b.eq .Ltmp3  // b.none
ldr x0, [sp, #56]
ldr w1, [x0]
ldr x0, [sp, #48]
ldr w0, [x0]
cmp w1, w0
b.cs .Ltmp2  // b.hs, b.nlast
mov w0, #0xffffffff // #-1
b .Ltmp5
.Ltmp2:
mov w0, #0x1 // #1
b .Ltmp5
.Ltmp3:
ldr x1, [sp, #56]
ldr x0, [sp, #32]
cmp x1, x0
b.ls .Ltmp4  // b.plast
b .Ltmp1
.Ltmp4:
nop
mov w0, #0x0 // #0
.Ltmp5:
add sp, sp, #0x40
ret