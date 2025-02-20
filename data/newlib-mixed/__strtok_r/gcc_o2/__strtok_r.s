__strtok_r:
cbz x0, .Ltmp10
.Ltmp0:
mov x7, x0
mov x5, x1
ldrb w6, [x7], #1
b .Ltmp2
.Ltmp1:
cmp w6, w4
b.eq .Ltmp7  // b.none
.Ltmp2:
ldrb w4, [x5], #1
cbnz w4, .Ltmp1
cbz w6, .Ltmp12
.Ltmp3:
mov x6, x7
mov x4, x1
ldrb w5, [x6], #1
b .Ltmp5
.Ltmp4:
cbz w3, .Ltmp8
.Ltmp5:
ldrb w3, [x4], #1
cmp w5, w3
b.ne .Ltmp4  // b.any
cbnz w5, .Ltmp9
mov x6, #0x0 // #0
str x6, [x2]
.Ltmp6:
ret
.Ltmp7:
cbz w3, .Ltmp13
mov x0, x7
b .Ltmp0
.Ltmp8:
mov x7, x6
b .Ltmp3
.Ltmp9:
strb wzr, [x7]
str x6, [x2]
b .Ltmp6
.Ltmp10:
ldr x0, [x2]
cbnz x0, .Ltmp0
mov x0, #0x0 // #0
.Ltmp11:
ret
.Ltmp12:
mov x0, #0x0 // #0
str xzr, [x2]
b .Ltmp11
.Ltmp13:
str x7, [x2]
strb wzr, [x0]
ret