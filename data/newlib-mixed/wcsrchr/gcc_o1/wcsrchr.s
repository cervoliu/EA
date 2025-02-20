wcsrchr:
mov x3, x0
ldr w0, [x0]
cbz w0, .Ltmp3
mov x0, x3
.Ltmp0:
ldr w2, [x0, #4]!
cbnz w2, .Ltmp0
cmp x3, x0
b.hi .Ltmp4  // b.pmore
.Ltmp1:
ldr w2, [x0]
cmp w2, w1
b.eq .Ltmp2  // b.none
sub x0, x0, #0x4
cmp x3, x0
b.ls .Ltmp1  // b.plast
mov x0, #0x0 // #0
.Ltmp2:
ret
.Ltmp3:
mov x0, x3
b .Ltmp1
.Ltmp4:
mov x0, #0x0 // #0
b .Ltmp2