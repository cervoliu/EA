wcspbrk:
ldr w8, [x0]
cbz w8, .Ltmp4
ldr w9, [x1], #4
b .Ltmp1
.Ltmp0:
ldr w8, [x0, #4]!
cbz w8, .Ltmp4
.Ltmp1:
mov x10, x1
mov w11, w9
cbz w9, .Ltmp0
.Ltmp2:
cmp w8, w11
b.eq .Ltmp3  // b.none
ldr w11, [x10], #4
cbnz w11, .Ltmp2
b .Ltmp0
.Ltmp3:
ret
.Ltmp4:
mov x0, xzr
ret