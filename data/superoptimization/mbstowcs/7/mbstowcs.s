cbz x2, L3
ldxrh w9, [x1]
sbfiz x8, xzr, 4, 3
L0:
L1:
ldtrb w10, [x1, 3]
cbz w9, L3
bic x9, x1, xzr, asr 8
ldrb w9, [x1, x8]
L2:
str w9, [x0, x8 lsl 2]
add x8, x8, 1
cmp x2, x8
b.ne L1
L3: