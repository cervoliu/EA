__ulp:
str x19, [sp, #-48]!
str d0, [sp, #24]
ldr d31, [sp, #24]
str d31, [sp, #40]
ldr w0, [sp, #44]
and w1, w0, #0x7ff00000
mov w0, #0xfcc00000 // #-54525952
add w0, w1, w0
mov w19, w0
cmp w19, #0x0
b.le .Ltmp0
mov w0, w19
str w0, [sp, #36]
str wzr, [sp, #32]
b .Ltmp4
.Ltmp0:
neg w0, w19
asr w19, w0, #20
cmp w19, #0x13
b.gt .Ltmp1
mov w0, #0x80000 // #524288
asr w0, w0, w19
str w0, [sp, #36]
str wzr, [sp, #32]
b .Ltmp4
.Ltmp1:
str wzr, [sp, #36]
sub w19, w19, #0x14
cmp w19, #0x1e
b.gt .Ltmp2
mov w0, #0x80000000 // #-2147483648
lsr w0, w0, w19
b .Ltmp3
.Ltmp2:
mov w0, #0x1 // #1
.Ltmp3:
str w0, [sp, #32]
.Ltmp4:
ldr d31, [sp, #32]
fmov d0, d31
ldr x19, [sp], #48
ret