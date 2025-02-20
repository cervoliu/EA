__strtok_r:
mov x8, x0
cbnz x0, .Ltmp0
ldr x8, [x2]
cbz x8, .Ltmp9
.Ltmp0:
mov x0, x8
mov x9, x8
.Ltmp1:
ldrb w10, [x9], #1
mov x11, x1
.Ltmp2:
ldrb w12, [x11]
cbz w12, .Ltmp3
add x11, x11, #0x1
cmp w10, w12
b.ne .Ltmp2  // b.any
mov x0, x9
cbnz w3, .Ltmp1
mov x0, x8
str x9, [x2]
strb wzr, [x8]
ret
.Ltmp3:
cbz w10, .Ltmp7
mov x8, x9
.Ltmp4:
ldrb w10, [x8], #1
mov x11, x1
.Ltmp5:
ldrb w12, [x11]
cmp w12, w10
b.eq .Ltmp6  // b.none
add x11, x11, #0x1
cbnz w12, .Ltmp5
mov x9, x8
b .Ltmp4
.Ltmp6:
cbz w10, .Ltmp8
strb wzr, [x9]
str x8, [x2]
ret
.Ltmp7:
mov x0, xzr
.Ltmp8:
str xzr, [x2]
ret
.Ltmp9:
mov x0, xzr
ret