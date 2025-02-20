wcpncpy:
.Ltmp0:
cbz x2, .Ltmp1
sub x2, x2, #0x1
mov x3, x0
ldr w4, [x1], #4
str w4, [x3], #4
cbz w4, .Ltmp2
mov x0, x3
b .Ltmp0
.Ltmp1:
mov x1, #0x0 // #0
b .Ltmp4
.Ltmp2:
mov x1, #0x0 // #0
cbz x2, .Ltmp5
.Ltmp3:
str wzr, [x3, x1, lsl #2]
mov x4, x1
add x1, x1, #0x1
cmp x2, x1
b.ne .Ltmp3  // b.any
add x3, x3, #0x4
mov x1, x0
add x0, x3, x4, lsl #2
.Ltmp4:
cmp x1, #0x0
csel x0, x1, x0, ne // ne = any
ret
.Ltmp5:
mov x1, x0
mov x0, x3
b .Ltmp4