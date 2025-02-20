argz_stringify:
cmp x1, #0x2
b.cc .Ltmp0  // b.lo, b.ul, b.last
subs x8, x1, #0x1
b.ne .Ltmp2  // b.any
.Ltmp0:
ret
.Ltmp1:
subs x8, x8, #0x1
add x0, x0, #0x1
b.eq .Ltmp0  // b.none
.Ltmp2:
ldrb w9, [x0]
cbnz w9, .Ltmp1
strb w2, [x0]
b .Ltmp1