__fpclassifyf:
sub sp, sp, #0x20
str s0, [sp, #12]
ldr s31, [sp, #12]
str s31, [sp, #24]
ldr w0, [sp, #24]
str w0, [sp, #28]
ldr w0, [sp, #28]
cmp w0, #0x0
b.eq .Ltmp0  // b.none
ldr w1, [sp, #28]
mov w0, #0x80000000 // #-2147483648
cmp w1, w0
b.ne .Ltmp1  // b.any
.Ltmp0:
mov w0, #0x2 // #2
b .Ltmp10
.Ltmp1:
ldr w1, [sp, #28]
mov w0, #0x7fffff // #8388607
cmp w1, w0
b.ls .Ltmp2  // b.plast
ldr w1, [sp, #28]
mov w0, #0x7f7fffff // #2139095039
cmp w1, w0
b.ls .Ltmp3  // b.plast
.Ltmp2:
ldr w1, [sp, #28]
mov w0, #0x807fffff // #-2139095041
cmp w1, w0
b.ls .Ltmp4  // b.plast
ldr w1, [sp, #28]
mov w0, #0xff7fffff // #-8388609
cmp w1, w0
b.hi .Ltmp4  // b.pmore
.Ltmp3:
mov w0, #0x4 // #4
b .Ltmp10
.Ltmp4:
ldr w0, [sp, #28]
cmp w0, #0x0
b.eq .Ltmp5  // b.none
ldr w1, [sp, #28]
mov w0, #0x7fffff // #8388607
cmp w1, w0
b.ls .Ltmp6  // b.plast
.Ltmp5:
ldr w1, [sp, #28]
mov w0, #0x80000000 // #-2147483648
cmp w1, w0
b.ls .Ltmp7  // b.plast
ldr w1, [sp, #28]
mov w0, #0x807fffff // #-2139095041
cmp w1, w0
b.hi .Ltmp7  // b.pmore
.Ltmp6:
mov w0, #0x3 // #3
b .Ltmp10
.Ltmp7:
ldr w1, [sp, #28]
mov w0, #0x7f800000 // #2139095040
cmp w1, w0
b.eq .Ltmp8  // b.none
ldr w0, [sp, #28]
cmn w0, #0x800, lsl #12
b.ne .Ltmp9  // b.any
.Ltmp8:
mov w0, #0x1 // #1
b .Ltmp10
.Ltmp9:
mov w0, #0x0 // #0
.Ltmp10:
add sp, sp, #0x20
ret