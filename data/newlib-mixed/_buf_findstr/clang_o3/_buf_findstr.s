_buf_findstr:
ldr x8, [x2]
cbz x8, .Ltmp5
ldr x9, [x1]
mov x10, xzr
ldrb w11, [x0], #1
mov x12, x9
b .Ltmp1
.Ltmp0:
add x10, x10, #0x1
add x12, x12, #0x1
cmp x10, x8
b.eq .Ltmp4  // b.none
.Ltmp1:
ldrb w13, [x9, x10]
cmp w11, w13
b.ne .Ltmp0  // b.any
cbz w11, .Ltmp3
mov x13, xzr
mov w14, w11
.Ltmp2:
ldrb w15, [x12, x13]
cmp w14, w15
b.ne .Ltmp0  // b.any
ldrb w14, [x0, x13]
add x13, x13, #0x1
cbnz w14, .Ltmp2
add x10, x10, x13
.Ltmp3:
and x10, x10, #0xffffffff
mov w0, #0x1 // #1
add x11, x9, x10
sub x9, x8, x10
str x11, [x1]
str x9, [x2]
ret
.Ltmp4:
lsr x9, x8, #32
cbnz x9, .Ltmp6
.Ltmp5:
ldr x10, [x1]
mov w0, wzr
str xzr, [x2]
add x8, x10, x8
str x8, [x1]
ret
.Ltmp6:
mov w0, wzr
ret