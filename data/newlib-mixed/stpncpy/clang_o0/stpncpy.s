stpncpy:
sub sp, sp, #0x40
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
str xzr, [sp, #32]
ldr x8, [sp, #48]
and x8, x8, #0x7
ldr x9, [sp, #56]
and x9, x9, #0x7
orr x8, x8, x9
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #40]
subs x8, x8, #0x8
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp7
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #56]
str x8, [sp, #24]
ldr x8, [sp, #48]
str x8, [sp, #16]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #40]
subs x8, x8, #0x8
cset w8, cc // cc = lo, ul, last
mov w9, #0x0 // #0
str w9, [sp, #12]
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr x8, [x8]
mov x9, #0x101010101010101 // #72340172838076673
subs x8, x8, x9
ldr x9, [sp, #16]
ldr x9, [x9]
bic x8, x8, x9
ands x8, x8, #0x8080808080808080
cset w8, eq // eq = none
str w8, [sp, #12]
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #12]
tbz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #40]
subs x8, x8, #0x8
str x8, [sp, #40]
ldr x8, [sp, #16]
add x9, x8, #0x8
str x9, [sp, #16]
ldr x8, [x8]
ldr x9, [sp, #24]
add x10, x9, #0x8
str x10, [sp, #24]
str x8, [x9]
b .Ltmp2
.Ltmp6:
ldr x8, [sp, #24]
str x8, [sp, #56]
ldr x8, [sp, #16]
str x8, [sp, #48]
b .Ltmp7
.Ltmp7:
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #40]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp12
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #40]
subs x8, x8, #0x1
str x8, [sp, #40]
ldr x8, [sp, #48]
add x9, x8, #0x1
str x9, [sp, #48]
ldrb w8, [x8]
ldr x9, [sp, #56]
add x10, x9, #0x1
str x10, [sp, #56]
strb w8, [x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #56]
subs x8, x8, #0x1
str x8, [sp, #32]
b .Ltmp12
.Ltmp11:
b .Ltmp8
.Ltmp12:
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #40]
subs x9, x8, #0x1
str x9, [sp, #40]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp15
b .Ltmp14
.Ltmp14:
ldr x8, [sp, #56]
add x9, x8, #0x1
str x9, [sp, #56]
strb wzr, [x8]
b .Ltmp13
.Ltmp15:
ldr x8, [sp, #32]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
ldr x8, [sp, #32]
str x8, [sp]
b .Ltmp18
.Ltmp17:
ldr x8, [sp, #56]
str x8, [sp]
b .Ltmp18
.Ltmp18:
ldr x0, [sp]
add sp, sp, #0x40
ret