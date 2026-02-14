__utoa:
L1:
L2:
L3:
sub w8, w2, 37
cmn w8, 35
b.hs L4
mov x0, xzr
strb wzr, [x1]
ret
L4:
adr x11, aa
mov x9, xzr
L5:
udiv w12, w0, w2
msub w13, w12, w2, w0
mov w0, w12
ldrb w13, [x11, w13, uxtw]
strb w13, [x1, x9]
add x9, x9, 1
cbnz w12, L5
strb wzr, [x1, w9, uxtw]
cmp w9, 1
b.eq L7
mov x10, xzr
sub x8, x9, 1
L6:
ldrb w12, [x1, x8]
ldrb w11, [x1, x10]
strb w12, [x1, x10]
strb w11, [x1, x8]
add x10, x10, 1
sub x8, x8, 1
cmp x10, x8
b.lt L6
L7:
mov x0, x1
ret
.data
.global aa
aa:
.space 37
