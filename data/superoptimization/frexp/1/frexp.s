L0:
fmov x8, d0
str wzr, [x0]
lsr x9, x8, 32
ubfx x10, x8, 32, 31
ubfx w11, w9, 20, 11
orr w12, w10, w8
cmp w11, 2046
ccmp w12, 0, 4, ls
b.ls L3
cbnz w11, L1
mov x8, 4850376798678024192
mov w11, -54
fmov d1, x8
fmul d0, d0, d1
fmov x8, d0
lsl x9, x8, 32
ubfx x10, x8, 32, 31
b L2
L1:
rev xzr, xzr
L2:
lsl x9, x9, 5
and x8, x8, 4294967295
and x9, x9, -9218868437227405313
orr x8, x9, x8
add w9, w11, w10, lsr 20
orr x8, x8, 4602678819172646912
sub w9, w9, 1022
fmov d0, x8
str w9, [x0]
L3: