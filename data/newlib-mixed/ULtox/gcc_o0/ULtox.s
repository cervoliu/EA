ULtox:
.Ltmp0:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
str w3, [sp, #8]
ldr w0, [sp, #8]
and w0, w0, #0xf
cmp w0, #0x6
b.eq .Ltmp1  // b.none
cmp w0, #0x6
b.gt .Ltmp7
cmp w0, #0x5
b.eq .Ltmp3  // b.none
cmp w0, #0x5
b.gt .Ltmp7
cmp w0, #0x4
b.eq .Ltmp6  // b.none
cmp w0, #0x4
b.gt .Ltmp7
cmp w0, #0x3
b.eq .Ltmp5  // b.none
cmp w0, #0x3
b.gt .Ltmp7
cmp w0, #0x2
b.eq .Ltmp2  // b.none
cmp w0, #0x2
b.gt .Ltmp7
cmp w0, #0x0
b.eq .Ltmp1  // b.none
cmp w0, #0x1
b.eq .Ltmp3  // b.none
b .Ltmp7
.Ltmp1:
ldr x0, [sp, #24]
add x1, x0, #0x8
strh wzr, [x1]
ldr x0, [sp, #24]
add x0, x0, #0x6
ldrh w1, [x1]
strh w1, [x0]
ldr x1, [sp, #24]
add x1, x1, #0x4
ldrh w0, [x0]
strh w0, [x1]
ldr x0, [sp, #24]
add x0, x0, #0x2
ldrh w1, [x1]
strh w1, [x0]
ldrh w1, [x0]
ldr x0, [sp, #24]
strh w1, [x0]
b .Ltmp7
.Ltmp2:
ldr x0, [sp, #24]
add x0, x0, #0x8
strh wzr, [x0]
b .Ltmp4
.Ltmp3:
ldr w0, [sp, #12]
and w2, w0, #0xffff
ldr x0, [sp, #24]
add x0, x0, #0x8
mov w1, #0x403e // #16446
add w1, w2, w1
and w1, w1, #0xffff
strh w1, [x0]
.Ltmp4:
ldr x0, [sp, #16]
ldr w0, [x0]
and w1, w0, #0xffff
ldr x0, [sp, #24]
strh w1, [x0]
ldr x0, [sp, #16]
ldr w0, [x0]
lsr w1, w0, #16
ldr x0, [sp, #24]
add x0, x0, #0x2
and w1, w1, #0xffff
strh w1, [x0]
ldr x0, [sp, #16]
add x0, x0, #0x4
ldr w1, [x0]
ldr x0, [sp, #24]
add x0, x0, #0x4
and w1, w1, #0xffff
strh w1, [x0]
ldr x0, [sp, #16]
add x0, x0, #0x4
ldr w0, [x0]
lsr w1, w0, #16
ldr x0, [sp, #24]
add x0, x0, #0x6
and w1, w1, #0xffff
strh w1, [x0]
b .Ltmp7
.Ltmp5:
ldr x0, [sp, #24]
add x0, x0, #0x8
mov w1, #0x7fff // #32767
strh w1, [x0]
ldr x0, [sp, #24]
add x0, x0, #0x6
mov w1, #0xffff8000 // #-32768
strh w1, [x0]
ldr x0, [sp, #24]
strh wzr, [x0]
ldr x0, [sp, #24]
add x0, x0, #0x2
ldr x1, [sp, #24]
ldrh w1, [x1]
strh w1, [x0]
ldr x1, [sp, #24]
add x1, x1, #0x4
ldrh w0, [x0]
strh w0, [x1]
b .Ltmp7
.Ltmp6:
ldr x0, [sp, #24]
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr q30, [x1]
str q30, [x0]
.Ltmp7:
ldr w0, [sp, #8]
and w0, w0, #0x100
cmp w0, #0x0
b.eq .Ltmp8  // b.none
ldr x0, [sp, #24]
add x0, x0, #0x8
ldrh w1, [x0]
ldr x0, [sp, #24]
add x0, x0, #0x8
orr w1, w1, #0xffff8000
and w1, w1, #0xffff
strh w1, [x0]
.Ltmp8:
nop
add sp, sp, #0x20
ret