__strtok_r:
cbnz x0, .Ltmp1
ldr x0, [x2]
cbnz x0, .Ltmp1
b .Ltmp10
.Ltmp0:
mov x0, x7
.Ltmp1:
mov x7, x0
ldrb w6, [x7], #1
mov x5, x1
.Ltmp2:
ldrb w4, [x5], #1
cbz w4, .Ltmp3
cmp w6, w4
b.ne .Ltmp2  // b.any
cbnz w3, .Ltmp0
str x7, [x2]
strb wzr, [x0]
b .Ltmp10
.Ltmp3:
cbz w6, .Ltmp6
.Ltmp4:
mov x6, x7
ldrb w5, [x6], #1
mov x4, x1
.Ltmp5:
ldrb w3, [x4], #1
cmp w5, w3
b.eq .Ltmp7  // b.none
cbnz w3, .Ltmp5
mov x7, x6
b .Ltmp4
.Ltmp6:
str xzr, [x2]
mov x0, #0x0 // #0
b .Ltmp10
.Ltmp7:
cbz w5, .Ltmp8
strb wzr, [x7]
b .Ltmp9
.Ltmp8:
mov x6, #0x0 // #0
.Ltmp9:
str x6, [x2]
.Ltmp10:
ret
