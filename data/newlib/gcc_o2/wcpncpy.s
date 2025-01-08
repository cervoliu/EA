wcpncpy:
b .Ltmp1
.Ltmp0:
ldr w3, [x1], #4
sub x4, x2, #0x1
str w3, [x0], #4
cbz w3, .Ltmp3
mov x2, x4
.Ltmp1:
mov x5, x0
cbnz x2, .Ltmp0
mov x0, x5
.Ltmp2:
ret
.Ltmp3:
sub x2, x2, #0x2
mov x1, #0x0 // #0
cbz x4, .Ltmp5
nop
nop
nop
.Ltmp4:
str wzr, [x0, x1, lsl #2]
add x1, x1, #0x1
cmp x4, x1
b.ne .Ltmp4  // b.any
add x1, x0, x2, lsl #2
add x0, x1, #0x4
.Ltmp5:
cbz x5, .Ltmp2
mov x0, x5
b .Ltmp2