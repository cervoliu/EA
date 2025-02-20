frexp:
.Ltmp0:
sub sp, sp, #0x40
str d0, [sp, #48]
str x0, [sp, #40]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #48]
str x8, [sp, #16]
ldr w8, [sp, #20]
str w8, [sp, #36]
ldr w8, [sp, #16]
str w8, [sp, #28]
b .Ltmp2
.Ltmp2:
ldr w9, [sp, #36]
mov w8, #0x7fffffff // #2147483647
and w8, w8, w9
str w8, [sp, #32]
ldr x8, [sp, #40]
str wzr, [x8]
ldr w8, [sp, #32]
mov w9, #0x7ff00000 // #2146435072
subs w8, w8, w9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #32]
ldr w9, [sp, #28]
orr w8, w8, w9
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #48]
str x8, [sp, #56]
b .Ltmp12
.Ltmp5:
ldr w8, [sp, #32]
subs w8, w8, #0x100, lsl #12
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp9
b .Ltmp6
.Ltmp6:
ldr d0, [sp, #48]
adrp x8, .Ltmp0
ldr d1, [x8]
fmul d0, d0, d1
str d0, [sp, #48]
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #48]
str x8, [sp, #8]
ldr w8, [sp, #12]
str w8, [sp, #36]
b .Ltmp8
.Ltmp8:
ldr w8, [sp, #36]
and w8, w8, #0x7fffffff
str w8, [sp, #32]
ldr x9, [sp, #40]
mov w8, #0xffffffca // #-54
str w8, [x9]
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #32]
asr w8, w8, #20
subs w10, w8, #0x3fe
ldr x9, [sp, #40]
ldr w8, [x9]
add w8, w8, w10
str w8, [x9]
ldr w8, [sp, #36]
and w8, w8, #0x800fffff
orr w8, w8, #0x3fe00000
str w8, [sp, #36]
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #48]
str x8, [sp]
ldr w8, [sp, #36]
str w8, [sp, #4]
ldr x8, [sp]
str x8, [sp, #48]
b .Ltmp11
.Ltmp11:
ldr x8, [sp, #48]
str x8, [sp, #56]
b .Ltmp12
.Ltmp12:
ldr d0, [sp, #56]
add sp, sp, #0x40
ret