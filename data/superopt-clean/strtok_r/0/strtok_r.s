strtok_r:
cbnz x0, .Ltmp0
ldr x0, [x2]
cbz x0, .Ltmp10
.Ltmp0:
mov x8, x0
.Ltmp1:
ldrb w9, [x8], #1
mov x10, x1
.Ltmp2:
ldrb w11, [x10]
cbz w11, .Ltmp3
add x10, x10, #0x1
cmp w9, w11
b.ne .Ltmp2  // b.any
mov x0, x8
b .Ltmp1
.Ltmp3:
cbz w9, .Ltmp7
mov x9, x8
.Ltmp4:
ldrb w10, [x9], #1
mov x11, x1
.Ltmp5:
ldrb w12, [x11]
cmp w12, w10
b.eq .Ltmp6  // b.none
add x11, x11, #0x1
cbnz w12, .Ltmp5
mov x8, x9
b .Ltmp4
.Ltmp6:
cbz w10, .Ltmp8
strb wzr, [x8]
b .Ltmp9
.Ltmp7:
mov x9, xzr
mov x0, xzr
b .Ltmp9
.Ltmp8:
mov x9, xzr
.Ltmp9:
str x9, [x2]
.Ltmp10:
ret
