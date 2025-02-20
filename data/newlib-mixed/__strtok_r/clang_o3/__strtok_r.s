__strtok_r:
cbnz x0, .Ltmp0
ldr x0, [x2]
cbz x0, .Ltmp10
.Ltmp0:
mov x8, x0
cbz w3, .Ltmp3
.Ltmp1:
ldrb w9, [x8], #1
mov x10, x1
.Ltmp2:
ldrb w11, [x10]
cbz w11, .Ltmp5
add x10, x10, #0x1
cmp w9, w11
b.ne .Ltmp2  // b.any
mov x0, x8
b .Ltmp1
.Ltmp3:
ldrb w9, [x8], #1
mov x10, x1
.Ltmp4:
ldrb w11, [x10]
cbz w11, .Ltmp5
add x10, x10, #0x1
cmp w9, w11
b.ne .Ltmp4  // b.any
str x8, [x2]
strb wzr, [x0]
ret
.Ltmp5:
cbz w9, .Ltmp9
mov x9, x8
.Ltmp6:
ldrb w10, [x9], #1
mov x11, x1
.Ltmp7:
ldrb w12, [x11]
cmp w12, w10
b.eq .Ltmp8  // b.none
add x11, x11, #0x1
cbnz w12, .Ltmp7
mov x8, x9
b .Ltmp6
.Ltmp8:
cbz w10, .Ltmp11
strb wzr, [x8]
str x9, [x2]
ret
.Ltmp9:
mov x0, xzr
str xzr, [x2]
.Ltmp10:
ret
.Ltmp11:
str xzr, [x2]
ret