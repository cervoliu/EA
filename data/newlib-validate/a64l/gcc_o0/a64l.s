a64l:
sub sp, sp, #0x30
str x0, [sp, #8]
str xzr, [sp, #24]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
b .Ltmp13
.Ltmp0:
ldr x0, [sp, #8]
str x0, [sp, #40]
str wzr, [sp, #36]
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #40]
ldrb w0, [x0]
cmp w0, #0x0
b.eq .Ltmp2  // b.none
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp2:
ldr w0, [sp, #36]
add w0, w0, #0x1
str w0, [sp, #36]
.Ltmp3:
ldr w0, [sp, #36]
cmp w0, #0x5
b.le .Ltmp1
b .Ltmp11
.Ltmp4:
ldr x0, [sp, #40]
sub x0, x0, #0x1
str x0, [sp, #40]
ldr x0, [sp, #40]
ldrb w0, [x0]
strb w0, [sp, #23]
ldrb w0, [sp, #23]
cmp w0, #0x7a
b.gt .Ltmp9
cmp w0, #0x61
b.ge .Ltmp8  // b.tcont
cmp w0, #0x5a
b.gt .Ltmp9
cmp w0, #0x41
b.ge .Ltmp7  // b.tcont
cmp w0, #0x2f
b.eq .Ltmp5  // b.none
cmp w0, #0x2f
b.lt .Ltmp9  // b.tstop
sub w0, w0, #0x30
cmp w0, #0x9
b.hi .Ltmp9  // b.pmore
b .Ltmp6
.Ltmp5:
mov w0, #0x1 // #1
str w0, [sp, #32]
b .Ltmp10
.Ltmp6:
ldrb w0, [sp, #23]
sub w0, w0, #0x2e
str w0, [sp, #32]
b .Ltmp10
.Ltmp7:
ldrb w0, [sp, #23]
sub w0, w0, #0x35
str w0, [sp, #32]
b .Ltmp10
.Ltmp8:
ldrb w0, [sp, #23]
sub w0, w0, #0x3b
str w0, [sp, #32]
b .Ltmp10
.Ltmp9:
str wzr, [sp, #32]
nop
.Ltmp10:
ldr x0, [sp, #24]
lsl x1, x0, #6
ldrsw x0, [sp, #32]
add x0, x1, x0
str x0, [sp, #24]
.Ltmp11:
ldr x1, [sp, #40]
ldr x0, [sp, #8]
cmp x1, x0
b.hi .Ltmp4  // b.pmore
ldr x0, [sp, #24]
and x0, x0, #0x80000000
cmp x0, #0x0
b.eq .Ltmp12  // b.none
ldr x1, [sp, #24]
mov x0, #0xffffffff00000000 // #-4294967296
add x0, x1, x0
b .Ltmp13
.Ltmp12:
ldr x0, [sp, #24]
.Ltmp13:
add sp, sp, #0x30
ret