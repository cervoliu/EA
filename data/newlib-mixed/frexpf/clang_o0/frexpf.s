frexpf:
sub sp, sp, #0x30
str s0, [sp, #40]
str x0, [sp, #32]
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #40]
str w8, [sp, #20]
ldr w8, [sp, #20]
str w8, [sp, #28]
b .Ltmp1
.Ltmp1:
ldr w9, [sp, #28]
mov w8, #0x7fffffff // #2147483647
and w8, w8, w9
str w8, [sp, #24]
ldr x8, [sp, #32]
str wzr, [x8]
ldrsw x8, [sp, #24]
mov x9, #0x7f800000 // #2139095040
subs x8, x8, x9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #24]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #40]
str w8, [sp, #44]
b .Ltmp11
.Ltmp4:
ldrsw x8, [sp, #24]
subs x8, x8, #0x800, lsl #12
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp8
b .Ltmp5
.Ltmp5:
ldr s0, [sp, #40]
movi v1.2s, #0x4c, lsl #24
fmul s0, s0, s1
str s0, [sp, #40]
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #40]
str w8, [sp, #16]
ldr w8, [sp, #16]
str w8, [sp, #28]
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #28]
and w8, w8, #0x7fffffff
str w8, [sp, #24]
ldr x9, [sp, #32]
mov w8, #0xffffffe7 // #-25
str w8, [x9]
b .Ltmp8
.Ltmp8:
ldr w8, [sp, #24]
asr w8, w8, #23
subs w10, w8, #0x7e
ldr x9, [sp, #32]
ldr w8, [x9]
add w8, w8, w10
str w8, [x9]
ldr w8, [sp, #28]
and w8, w8, #0x807fffff
orr w8, w8, #0x3f000000
str w8, [sp, #28]
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #28]
str w8, [sp, #12]
ldr w8, [sp, #12]
str w8, [sp, #40]
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #40]
str w8, [sp, #44]
b .Ltmp11
.Ltmp11:
ldr s0, [sp, #44]
add sp, sp, #0x30
ret