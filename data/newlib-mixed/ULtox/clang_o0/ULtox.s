ULtox:
.Ltmp0:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
str w3, [sp, #8]
ldr w8, [sp, #8]
and w8, w8, #0xf
subs w8, w8, #0x0
str x8, [sp]
subs x8, x8, #0x6
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp3
ldr x11, [sp]
adrp x10, .Ltmp0
add x10, x10, #0x0
.Ltmp1:
adr x8, .Ltmp1
ldrsw x9, [x10, x11, lsl #2]
add x8, x8, x9
br x8
ldr x8, [sp, #24]
strh wzr, [x8, #8]
ldr x8, [sp, #24]
strh wzr, [x8, #6]
ldr x8, [sp, #24]
strh wzr, [x8, #4]
ldr x8, [sp, #24]
strh wzr, [x8, #2]
ldr x8, [sp, #24]
strh wzr, [x8]
b .Ltmp3
ldr x8, [sp, #24]
strh wzr, [x8, #8]
b .Ltmp2
ldr w8, [sp, #12]
mov w9, #0x3fff // #16383
add w8, w8, w9
add w8, w8, #0x3f
ldr x9, [sp, #24]
strh w8, [x9, #8]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #24]
strh w8, [x9]
ldr x8, [sp, #16]
ldr w8, [x8]
lsr w8, w8, #16
ldr x9, [sp, #24]
strh w8, [x9, #2]
ldr x8, [sp, #16]
ldr w8, [x8, #4]
ldr x9, [sp, #24]
strh w8, [x9, #4]
ldr x8, [sp, #16]
ldr w8, [x8, #4]
lsr w8, w8, #16
ldr x9, [sp, #24]
strh w8, [x9, #6]
b .Ltmp3
ldr x9, [sp, #24]
mov w8, #0x7fff // #32767
strh w8, [x9, #8]
ldr x9, [sp, #24]
mov w8, #0x8000 // #32768
strh w8, [x9, #6]
ldr x8, [sp, #24]
strh wzr, [x8]
ldr x8, [sp, #24]
strh wzr, [x8, #2]
ldr x8, [sp, #24]
strh wzr, [x8, #4]
b .Ltmp3
ldr x8, [sp, #24]
adrp x9, .Ltmp0
ldr q0, [x9]
str q0, [x8]
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #8]
ands w8, w8, #0x100
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x9, [sp, #24]
ldrh w8, [x9, #8]
orr w8, w8, #0x8000
strh w8, [x9, #8]
b .Ltmp5
.Ltmp5:
add sp, sp, #0x20
ret