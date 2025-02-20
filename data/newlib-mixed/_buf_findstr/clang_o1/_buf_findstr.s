_buf_findstr:
ldr x8, [x2]
cbz x8, .Ltmp6
mov x11, x0
ldr x9, [x1]
mov x10, xzr
ldrb w12, [x11], #1
add x13, x9, #0x1
b .Ltmp2
.Ltmp0:
tbnz w14, #0, .Ltmp5
.Ltmp1:
add x10, x10, #0x1
cmp x10, x8
b.eq .Ltmp8  // b.none
.Ltmp2:
ldrb w14, [x9, x10]
cmp w12, w14
b.ne .Ltmp1  // b.any
ldrb w16, [x0]
cmp w16, #0x0
cset w14, eq // eq = none
cbz w16, .Ltmp10
ldrb w17, [x9, x10]
mov x15, x10
cmp w16, w17
b.ne .Ltmp0  // b.any
mov x15, xzr
add x16, x13, x10
.Ltmp3:
ldrb w17, [x11, x15]
cmp w17, #0x0
cset w14, eq // eq = none
cbz w17, .Ltmp4
ldrb w18, [x16, x15]
add x15, x15, #0x1
cmp w17, w18
b.eq .Ltmp3  // b.none
add x15, x10, x15
b .Ltmp0
.Ltmp4:
add x10, x10, x15
add x15, x10, #0x1
.Ltmp5:
and x10, x15, #0xffffffff
mov w0, #0x1 // #1
add x11, x9, x10
sub x9, x8, x10
str x11, [x1]
str x9, [x2]
ret
.Ltmp6:
mov x9, xzr
cmp x8, x9
b.ne .Ltmp9  // b.any
.Ltmp7:
ldr x10, [x1]
mov w0, wzr
str xzr, [x2]
add x8, x10, x8
str x8, [x1]
ret
.Ltmp8:
and x9, x8, #0xffffffff
cmp x8, x9
b.eq .Ltmp7  // b.none
.Ltmp9:
mov w0, wzr
ret
.Ltmp10:
mov x15, x10
b .Ltmp5