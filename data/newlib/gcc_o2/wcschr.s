wcschr:
.Ltmp0:
ldr w2, [x0]
cmp w2, w1
b.eq .Ltmp1  // b.none
add x0, x0, #0x4
cbnz w2, .Ltmp0
mov x0, #0x0 // #0
.Ltmp1:
ret
