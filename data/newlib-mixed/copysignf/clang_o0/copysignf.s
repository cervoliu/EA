copysignf:
sub sp, sp, #0x20
str s0, [sp, #28]
str s1, [sp, #24]
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #28]
str w8, [sp, #12]
ldr w8, [sp, #12]
str w8, [sp, #20]
b .Ltmp1
.Ltmp1:
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #24]
str w8, [sp, #8]
ldr w8, [sp, #8]
str w8, [sp, #16]
b .Ltmp3
.Ltmp3:
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #20]
and w8, w8, #0x7fffffff
ldr w9, [sp, #16]
and w9, w9, #0x80000000
orr w8, w8, w9
str w8, [sp, #4]
ldr w8, [sp, #4]
str w8, [sp, #28]
b .Ltmp5
.Ltmp5:
ldr s0, [sp, #28]
add sp, sp, #0x20
ret