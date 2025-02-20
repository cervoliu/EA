wcsrchr:
mov x8, x0
sub x0, x0, #0x4
.Ltmp0:
ldr w9, [x0, #4]!
cbnz w9, .Ltmp0
b .Ltmp2
.Ltmp1:
ldr w9, [x0]
cmp w9, w1
b.eq .Ltmp3  // b.none
sub x0, x0, #0x4
.Ltmp2:
cmp x0, x8
b.cs .Ltmp1  // b.hs, b.nlast
mov x0, xzr
.Ltmp3:
ret
