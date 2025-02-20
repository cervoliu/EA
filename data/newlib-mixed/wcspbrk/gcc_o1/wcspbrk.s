wcspbrk:
ldr w4, [x0]
cbz w4, .Ltmp3
ldr w5, [x1]
.Ltmp0:
mov x3, x1
mov w2, w5
cbz w5, .Ltmp2
.Ltmp1:
cmp w2, w4
b.eq .Ltmp4  // b.none
ldr w2, [x3, #4]!
cbnz w2, .Ltmp1
.Ltmp2:
ldr w4, [x0, #4]!
cbnz w4, .Ltmp0
mov x0, #0x0 // #0
b .Ltmp4
.Ltmp3:
mov x0, #0x0 // #0
.Ltmp4:
ret
