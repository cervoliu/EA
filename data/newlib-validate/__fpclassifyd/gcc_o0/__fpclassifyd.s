__fpclassifyd:
sub sp, sp, #0x20
str d0, [sp, #8]
ldr d31, [sp, #8]
str d31, [sp, #16]
ldr w0, [sp, #20]
str w0, [sp, #28]
ldr w0, [sp, #16]
str w0, [sp, #24]
ldr w0, [sp, #28]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr w0, [sp, #24]
cmp w0, #0x0
b.eq .Ltmp1  // b.none
.Ltmp0:
ldr w1, [sp, #28]
mov w0, #0x80000000 // #-2147483648
cmp w1, w0
b.ne .Ltmp2  // b.any
ldr w0, [sp, #24]
cmp w0, #0x0
b.ne .Ltmp2  // b.any
.Ltmp1:
mov w0, #0x2 // #2
b .Ltmp11
.Ltmp2:
ldr w1, [sp, #28]
mov w0, #0xfffff // #1048575
cmp w1, w0
b.ls .Ltmp3  // b.plast
ldr w1, [sp, #28]
mov w0, #0x7fefffff // #2146435071
cmp w1, w0
b.ls .Ltmp4  // b.plast
.Ltmp3:
ldr w1, [sp, #28]
mov w0, #0x800fffff // #-2146435073
cmp w1, w0
b.ls .Ltmp5  // b.plast
ldr w1, [sp, #28]
mov w0, #0xffefffff // #-1048577
cmp w1, w0
b.hi .Ltmp5  // b.pmore
.Ltmp4:
mov w0, #0x4 // #4
b .Ltmp11
.Ltmp5:
ldr w1, [sp, #28]
mov w0, #0xfffff // #1048575
cmp w1, w0
b.ls .Ltmp6  // b.plast
ldr w0, [sp, #28]
cmp w0, #0x0
b.ge .Ltmp7  // b.tcont
ldr w1, [sp, #28]
mov w0, #0x800fffff // #-2146435073
cmp w1, w0
b.hi .Ltmp7  // b.pmore
.Ltmp6:
mov w0, #0x3 // #3
b .Ltmp11
.Ltmp7:
ldr w1, [sp, #28]
mov w0, #0x7ff00000 // #2146435072
cmp w1, w0
b.ne .Ltmp8  // b.any
ldr w0, [sp, #24]
cmp w0, #0x0
b.eq .Ltmp9  // b.none
.Ltmp8:
ldr w0, [sp, #28]
cmn w0, #0x100, lsl #12
b.ne .Ltmp10  // b.any
ldr w0, [sp, #24]
cmp w0, #0x0
b.ne .Ltmp10  // b.any
.Ltmp9:
mov w0, #0x1 // #1
b .Ltmp11
.Ltmp10:
mov w0, #0x0 // #0
.Ltmp11:
add sp, sp, #0x20
ret