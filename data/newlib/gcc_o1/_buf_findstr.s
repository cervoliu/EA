_buf_findstr:
ldr x11, [x2]
cbz x11, .Ltmp3
ldrb w9, [x0], #-1
ldr x10, [x1]
mov x4, #0x0 // #0
sub x8, x10, #0x1
b .Ltmp1
.Ltmp0:
add x4, x4, #0x1
cmp x11, x4
b.eq .Ltmp3  // b.none
.Ltmp1:
ldrb w3, [x10, x4]
cmp w3, w9
b.ne .Ltmp0  // b.any
cbz w9, .Ltmp5
add w3, w4, #0x1
sxtw x3, w3
mov w5, w9
sub x7, x0, x4
.Ltmp2:
ldrb w6, [x8, x3]
cmp w6, w5
b.ne .Ltmp0  // b.any
add x6, x3, #0x1
ldrb w5, [x7, x6]
cbz w5, .Ltmp6
mov x3, x6
b .Ltmp2
.Ltmp3:
ldr x0, [x1]
add x0, x0, x11
str x0, [x1]
mov x1, #0x0 // #0
mov w0, #0x0 // #0
.Ltmp4:
str x1, [x2]
ret
.Ltmp5:
mov w3, w4
.Ltmp6:
sxtw x3, w3
add x10, x10, x3
str x10, [x1]
ldr x1, [x2]
sub x1, x1, x3
mov w0, #0x1 // #1
b .Ltmp4