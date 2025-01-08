wcstok:
cbz x0, .Ltmp10
.Ltmp0:
mov x6, x0
mov x4, x1
ldr w5, [x6], #4
b .Ltmp2
.Ltmp1:
cmp w5, w3
b.eq .Ltmp7  // b.none
.Ltmp2:
ldr w3, [x4], #4
cbnz w3, .Ltmp1
cbz w5, .Ltmp12
.Ltmp3:
mov x7, x6
mov x4, x1
ldr w5, [x7], #4
b .Ltmp5
.Ltmp4:
cbz w3, .Ltmp8
.Ltmp5:
ldr w3, [x4], #4
cmp w5, w3
b.ne .Ltmp4  // b.any
cbnz w5, .Ltmp9
mov x7, #0x0 // #0
str x7, [x2]
.Ltmp6:
ret
.Ltmp7:
mov x0, x6
b .Ltmp0
.Ltmp8:
mov x6, x7
b .Ltmp3
.Ltmp9:
str wzr, [x6]
str x7, [x2]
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