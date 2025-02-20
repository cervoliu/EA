__ulp:
sub sp, sp, #0x20
str d0, [sp, #24]
ldr x8, [sp, #24]
str x8, [sp, #16]
ldr w8, [sp, #20]
and w8, w8, #0x7ff00000
mov w9, #0x3400000 // #54525952
subs w8, w8, w9
str w8, [sp, #4]
ldr w8, [sp, #4]
subs w8, w8, #0x0
cset w8, le
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #4]
str w8, [sp, #12]
str wzr, [sp, #8]
b .Ltmp8
.Ltmp1:
ldr w9, [sp, #4]
mov w8, wzr
subs w8, w8, w9
asr w8, w8, #20
str w8, [sp, #4]
ldr w8, [sp, #4]
subs w8, w8, #0x14
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w9, [sp, #4]
mov w8, #0x80000 // #524288
asr w8, w8, w9
str w8, [sp, #12]
str wzr, [sp, #8]
b .Ltmp7
.Ltmp3:
str wzr, [sp, #12]
ldr w8, [sp, #4]
subs w8, w8, #0x14
str w8, [sp, #4]
ldr w8, [sp, #4]
subs w8, w8, #0x1f
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
mov w8, #0x1 // #1
str w8, [sp]
b .Ltmp6
.Ltmp5:
ldr w9, [sp, #4]
mov w8, #0x1f // #31
subs w9, w8, w9
mov w8, #0x1 // #1
lsl w8, w8, w9
str w8, [sp]
b .Ltmp6
.Ltmp6:
ldr w8, [sp]
str w8, [sp, #8]
b .Ltmp7
.Ltmp7:
b .Ltmp8
.Ltmp8:
ldr d0, [sp, #8]
add sp, sp, #0x20
ret