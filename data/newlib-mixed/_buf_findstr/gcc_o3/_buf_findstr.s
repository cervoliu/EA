_buf_findstr:
ldr x12, [x2]
ldr x11, [x1]
cbz x12, .Ltmp6
ldrb w10, [x0], #-1
sub x9, x11, #0x1
mov x4, #0x0 // #0
b .Ltmp1
.Ltmp0:
add x4, x4, #0x1
cmp x12, x4
b.eq .Ltmp5  // b.none
.Ltmp1:
ldrb w3, [x11, x4]
cmp w3, w10
b.ne .Ltmp0  // b.any
mov w3, w4
cbz w10, .Ltmp7
.Ltmp2:
add w3, w3, #0x1
mov w5, w10
sub x8, x0, x4
sxtw x3, w3
b .Ltmp4
.Ltmp3:
ldrb w5, [x8, x6]
cbz w5, .Ltmp7
mov x3, x6
.Ltmp4:
ldrb w7, [x9, x3]
add x6, x3, #0x1
cmp w7, w5
b.eq .Ltmp3  // b.none
add x4, x4, #0x1
cmp x12, x4
b.eq .Ltmp5  // b.none
ldrb w5, [x11, x4]
mov w3, w4
cmp w5, w10
b.eq .Ltmp2  // b.none
add x4, x4, #0x1
cmp x12, x4
b.ne .Ltmp1  // b.any
nop
nop
nop
.Ltmp5:
add x11, x11, x12
.Ltmp6:
str x11, [x1]
mov x12, #0x0 // #0
mov w0, #0x0 // #0
str x12, [x2]
ret
.Ltmp7:
sxtw x3, w3
mov w0, #0x1 // #1
add x11, x11, x3
str x11, [x1]
sub x12, x12, x3
str x12, [x2]
ret