__ascii_mbtowc:
sub sp, sp, #0x40
str x0, [sp, #48]
str x1, [sp, #40]
str x2, [sp, #32]
str x3, [sp, #24]
str x4, [sp, #16]
ldr x8, [sp, #32]
str x8, [sp]
ldr x8, [sp, #40]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
add x8, sp, #0xc
str x8, [sp, #40]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
str wzr, [sp, #60]
b .Ltmp8
.Ltmp3:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
mov w8, #0xfffffffe // #-2
str w8, [sp, #60]
b .Ltmp8
.Ltmp5:
ldr x8, [sp]
ldrb w8, [x8]
ldr x9, [sp, #40]
str w8, [x9]
ldr x8, [sp]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
str wzr, [sp, #60]
b .Ltmp8
.Ltmp7:
mov w8, #0x1 // #1
str w8, [sp, #60]
b .Ltmp8
.Ltmp8:
ldr w0, [sp, #60]
add sp, sp, #0x40
ret