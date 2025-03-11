_buf_findstr:
ldr x8, [x2]
cbz x8, .Ltmp6
mov x9, xzr
ldrb w11, [x0]
ldr x10, [x1]
b .Ltmp1
.Ltmp0:
add x9, x9, #0x1
cmp x9, x8
b.eq .Ltmp5  // b.none
.Ltmp1:
ldrb w12, [x10, x9]
cmp w11, w12
b.ne .Ltmp0  // b.any
cbz w11, .Ltmp4
add x12, x10, x9
mov w13, #0x1 // #1
.Ltmp2:
ldrb w14, [x0, x13]
cbz w14, .Ltmp3
ldrb w15, [x12, x13]
add x13, x13, #0x1
cmp w14, w15
b.eq .Ltmp2  // b.none
b .Ltmp0
.Ltmp3:
add x9, x9, x13
.Ltmp4:
and x9, x9, #0xffffffff
mov w0, #0x1 // #1
add x10, x10, x9
sub x9, x8, x9
str x10, [x1]
str x9, [x2]
ret
.Ltmp5:
lsr x9, x8, #32
cbnz x9, .Ltmp7
.Ltmp6:
ldr x10, [x1]
mov w0, wzr
str xzr, [x2]
add x8, x10, x8
str x8, [x1]
ret
.Ltmp7:
mov w0, wzr
ret