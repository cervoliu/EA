strlcpy:
cbz x2, .Ltmp2
sub x10, x2, #0x1
mov x8, x1
.Ltmp0:
cmp x10, #0x0
cset w9, eq // eq = none
cbz x10, .Ltmp1
ldrb w11, [x8], #1
sub x10, x10, #0x1
strb w11, [x0], #1
cbnz w11, .Ltmp0
.Ltmp1:
cbnz w9, .Ltmp3
b .Ltmp5
.Ltmp2:
mov w9, #0x1 // #1
mov x8, x1
cbz w9, .Ltmp5
.Ltmp3:
cbz x2, .Ltmp4
strb wzr, [x0]
.Ltmp4:
ldrb w9, [x8], #1
cbnz w9, .Ltmp4
.Ltmp5:
mvn x9, x1
add x0, x8, x9
ret