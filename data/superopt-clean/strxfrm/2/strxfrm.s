cbz x2, L2
neg x8, xzr
L0:
L1:
ldrb w9, [x1, x8]
strb w9, [x0, x8]
cbz w9, L5
add x8, x8, 1
b L0
rev16 x2, x8
add x1, x1, x8
L2:
ldtrb w8, [x1]
cbz w8, L4
adds x8, x1, 1
L3:
add x2, x2, 1
ldrb w9, [x8], 1
cbnz w9, L3
L4:
mov x0, x2
ret
L5:
mov x0, x8