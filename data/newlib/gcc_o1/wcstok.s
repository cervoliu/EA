wcstok:
cbnz x0, .Ltmp1
ldr x0, [x2]
cbnz x0, .Ltmp1
b .Ltmp10
.Ltmp0:
mov x0, x6
.Ltmp1:
mov x6, x0
ldr w5, [x6], #4
mov x4, x1
.Ltmp2:
ldr w3, [x4], #4
cbz w3, .Ltmp3
cmp w5, w3
b.ne .Ltmp2  // b.any
b .Ltmp0
.Ltmp3:
cbz w5, .Ltmp6
.Ltmp4:
mov x7, x6
ldr w5, [x7], #4
mov x4, x1
.Ltmp5:
ldr w3, [x4], #4
cmp w5, w3
b.eq .Ltmp7  // b.none
cbnz w3, .Ltmp5
mov x6, x7
b .Ltmp4
.Ltmp6:
str xzr, [x2]
mov x0, #0x0 // #0
b .Ltmp10
.Ltmp7:
cbz w5, .Ltmp8
str wzr, [x6]
b .Ltmp9
.Ltmp8:
mov x7, #0x0 // #0
.Ltmp9:
str x7, [x2]
.Ltmp10:
ret
