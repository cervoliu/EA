__hi0bits:
sub sp, sp, #0x10
str w0, [sp, #8]
str wzr, [sp, #4]
ldr w8, [sp, #8]
mov w9, #0xffff0000 // #-65536
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
mov w8, #0x10 // #16
str w8, [sp, #4]
ldr w8, [sp, #8]
lsl w8, w8, #16
str w8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #8]
mov w9, #0xff000000 // #-16777216
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #4]
add w8, w8, #0x8
str w8, [sp, #4]
ldr w8, [sp, #8]
lsl w8, w8, #8
str w8, [sp, #8]
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #8]
mov w9, #0xf0000000 // #-268435456
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #4]
add w8, w8, #0x4
str w8, [sp, #4]
ldr w8, [sp, #8]
lsl w8, w8, #4
str w8, [sp, #8]
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #8]
mov w9, #0xc0000000 // #-1073741824
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #4]
add w8, w8, #0x2
str w8, [sp, #4]
ldr w8, [sp, #8]
lsl w8, w8, #2
str w8, [sp, #8]
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #8]
mov w9, #0x80000000 // #-2147483648
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp11
b .Ltmp8
.Ltmp8:
ldr w8, [sp, #4]
add w8, w8, #0x1
str w8, [sp, #4]
ldr w8, [sp, #8]
ands w8, w8, #0x40000000
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp10
b .Ltmp9
.Ltmp9:
mov w8, #0x20 // #32
str w8, [sp, #12]
b .Ltmp12
.Ltmp10:
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #4]
str w8, [sp, #12]
b .Ltmp12
.Ltmp12:
ldr w0, [sp, #12]
add sp, sp, #0x10
ret