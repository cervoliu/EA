memccpy:
sub sp, sp, #0x60
str x0, [sp, #88]
str x1, [sp, #80]
str w2, [sp, #76]
str x3, [sp, #64]
str xzr, [sp, #56]
ldr x8, [sp, #88]
str x8, [sp, #48]
ldr x8, [sp, #80]
str x8, [sp, #40]
ldrb w8, [sp, #76]
strb w8, [sp, #23]
ldr x8, [sp, #64]
subs x8, x8, #0x8
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp11
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #40]
and x8, x8, #0x7
ldr x9, [sp, #48]
and x9, x9, #0x7
orr x8, x8, x9
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp11
b .Ltmp1
.Ltmp1:
str xzr, [sp, #8]
ldr x8, [sp, #48]
str x8, [sp, #32]
ldr x8, [sp, #40]
str x8, [sp, #24]
str wzr, [sp, #16]
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #16]
subs x8, x8, #0x8
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp5
b .Ltmp3
.Ltmp3:
ldr x9, [sp, #8]
ldrb w8, [sp, #23]
add x8, x8, x9, lsl #8
str x8, [sp, #8]
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #16]
add w8, w8, #0x1
str w8, [sp, #16]
b .Ltmp2
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #64]
subs x8, x8, #0x8
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp10
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
ldr x8, [x8]
str x8, [sp]
ldr x9, [sp, #8]
ldr x8, [sp]
eor x8, x8, x9
str x8, [sp]
ldr x8, [sp]
mov x9, #0x101010101010101 // #72340172838076673
subs x8, x8, x9
ldr x9, [sp]
bic x8, x8, x9
ands x8, x8, #0x8080808080808080
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
b .Ltmp10
.Ltmp9:
ldr x8, [sp, #24]
add x9, x8, #0x8
str x9, [sp, #24]
ldr x8, [x8]
ldr x9, [sp, #32]
add x10, x9, #0x8
str x10, [sp, #32]
str x8, [x9]
ldr x8, [sp, #64]
subs x8, x8, #0x8
str x8, [sp, #64]
b .Ltmp6
.Ltmp10:
ldr x8, [sp, #32]
str x8, [sp, #48]
ldr x8, [sp, #24]
str x8, [sp, #40]
b .Ltmp11
.Ltmp11:
b .Ltmp12
.Ltmp12:
ldr x8, [sp, #64]
subs x9, x8, #0x1
str x9, [sp, #64]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #40]
add x9, x8, #0x1
str x9, [sp, #40]
ldrb w8, [x8]
ldr x9, [sp, #48]
add x10, x9, #0x1
str x10, [sp, #48]
strb w8, [x9]
ldrb w9, [sp, #23]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp15
b .Ltmp14
.Ltmp14:
ldr x8, [sp, #48]
str x8, [sp, #56]
b .Ltmp16
.Ltmp15:
b .Ltmp12
.Ltmp16:
ldr x0, [sp, #56]
add sp, sp, #0x60
ret