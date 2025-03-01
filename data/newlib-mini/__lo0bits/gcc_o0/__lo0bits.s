__lo0bits:
stp x19, x20, [sp, #-32]!
str x0, [sp, #24]
ldr x0, [sp, #24]
ldr w19, [x0]
and w0, w19, #0x7
cmp w0, #0x0
b.eq .Ltmp2  // b.none
and w0, w19, #0x1
cmp w0, #0x0
b.eq .Ltmp0  // b.none
mov w0, #0x0 // #0
b .Ltmp8
.Ltmp0:
and w0, w19, #0x2
cmp w0, #0x0
b.eq .Ltmp1  // b.none
lsr w1, w19, #1
ldr x0, [sp, #24]
str w1, [x0]
mov w0, #0x1 // #1
b .Ltmp8
.Ltmp1:
lsr w1, w19, #2
ldr x0, [sp, #24]
str w1, [x0]
mov w0, #0x2 // #2
b .Ltmp8
.Ltmp2:
mov w20, #0x0 // #0
and w0, w19, #0xffff
cmp w0, #0x0
b.ne .Ltmp3  // b.any
mov w20, #0x10 // #16
lsr w19, w19, #16
.Ltmp3:
and w0, w19, #0xff
cmp w0, #0x0
b.ne .Ltmp4  // b.any
add w20, w20, #0x8
lsr w19, w19, #8
.Ltmp4:
and w0, w19, #0xf
cmp w0, #0x0
b.ne .Ltmp5  // b.any
add w20, w20, #0x4
lsr w19, w19, #4
.Ltmp5:
and w0, w19, #0x3
cmp w0, #0x0
b.ne .Ltmp6  // b.any
add w20, w20, #0x2
lsr w19, w19, #2
.Ltmp6:
and w0, w19, #0x1
cmp w0, #0x0
b.ne .Ltmp7  // b.any
add w20, w20, #0x1
lsr w19, w19, #1
cmp w19, #0x0
b.ne .Ltmp7  // b.any
mov w0, #0x20 // #32
b .Ltmp8
.Ltmp7:
ldr x0, [sp, #24]
str w19, [x0]
mov w0, w20
.Ltmp8:
ldp x19, x20, [sp], #32
ret