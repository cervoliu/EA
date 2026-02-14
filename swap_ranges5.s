L0:
L1:
L2:
L3:
cmp w1, w3
mov w8, w5
b.eq L8
L4:
mov w9, 1
L5:
ldr x13, [x4]
lsl x10, x9, x8
ldr x12, [x0]
lsl x11, x9, x1
bic x15, x12, x11
orr x14, x12, x11
and x11, x12, x11
tst x13, x10
csel x12, x15, x14, eq
str x12, [x0]
cbz x11, L6
ldr x11, [x4]
orr x10, x11, x10
str x10, [x4]
b L7
L6:
ldr x11, [x4]
bic x10, x11, x10
str x10, [x4]
L7:
cmp w1, 63
csinc w1, wzr, w1, pl
cset w11, eq
cmp w8, 63
cset w10, eq
add x4, x4, w10, uxtw 3
add x0, x0, w11, uxtw 3
csinc w8, wzr, w8, eq
cmp x0, x2
ccmp w1, w3, 0, eq
b.ne L5
L8:
mov x0, x4
orr x1, xzr, x8
ret

