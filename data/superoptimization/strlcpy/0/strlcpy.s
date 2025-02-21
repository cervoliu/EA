strlcpy:
mov x8, x1
cbz x2, .Ltmp2
sub x9, x2, #0x1
mov x8, x1
.Ltmp0:
cbz x9, .Ltmp1
ldrb w10, [x8], #1
sub x9, x9, #0x1
strb w10, [x0], #1
cbnz w10, .Ltmp0
b .Ltmp3
.Ltmp1:
strb wzr, [x0]
.Ltmp2:
ldrb w9, [x8], #1
cbnz w9, .Ltmp2
.Ltmp3:
mvn x9, x1
add x0, x8, x9
ret