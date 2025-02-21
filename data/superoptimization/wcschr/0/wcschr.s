wcschr:
.Ltmp0:
ldr w8, [x0]
cmp w8, w1
b.eq .Ltmp1  // b.none
add x0, x0, #0x4
cbnz w8, .Ltmp0
mov x0, xzr
.Ltmp1:
ret
