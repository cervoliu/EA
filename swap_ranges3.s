swap_ranges:
L0:
L1:
cmp x0, x2
mov w8, w5
b.ne L2
cmp w1, w3
b.eq L6
L2:
mov w9, 1
L3:
lsl x11, x9, x1
lsl x10, x9, x8
ldr x12, [x0]
ldr x13, [x4]
orr x14, x12, x11
bic x15, x12, x11
and x11, x12, x11
tst x13, x10
csel x12, x15, x14, eq
str x12, [x0]
cbz x11, L4
ldr x11, [x4]
orr x10, x11, x10
b L5
L4:
ldr x11, [x4]
bic x10, x11, x10
L5:
str x10, [x4]
cmp w1, 0
cset w11, eq
csinc w1, wzr, w1, eq
cmp w8, 63
add x0, x0, w11, uxtw 3
cset w10, eq
csinc w8, wzr, w8, eq
add x4, x4, w10, uxtw 3
cmp x0, x2
ccmp w1, w3, 0, eq
b.ne L3
L6:
and x9, x5, -4294967296
mov x0, x4
orr x1, x9, x8
ret

