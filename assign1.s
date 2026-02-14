L0:
L1:
L2:
L3:
L4:
str wzr, [x0]
cbz w2, L14
sub x8, x1, 1
sxth x4, w2
mov w1, 0
mov w6, 0
mov x5, 0
b L6
L5:
add x3, x0, w1, sxtw 2
add w7, w1, 1
and w4, w5, 268435455
lsr x5, x5, 28
sxth w1, w7
strh w1, [x0]
str w2, [x3, 4]
sub w6, w6, 24
sub x4, x4, 1
cbz w4, L8
L6:
ldrb w3, [x8, x4]
sub w2, w3, 48
cmp w2, 9
b.ls L13
sub w7, w3, 87
sub w2, w3, 55
sub w3, w3, 97
sxtw x7, w7
sxtw x2, w2
cmp w3, 5
csel x2, x2, x7, hi
L7:
add w3, w6, 4
lsl x2, x2, x6
orr x5, x5, x2
cmp w3, 27
mov w6, w3
sub x4, x4, 1
cbnz w4, L6
L8:
cbz x5, L9
add x2, x0, w1, sxtw 2
add w3, w1, 1
and w5, w5, 268435455
sxth w1, w3
strh w1, [x0]
str w5, [x2, 4]
L9:
cmp w1, 0
b.le L12
sxth x1, w1
b L11
L10:
strh w2, [x0]
sxth w2, w1
cbnz w3, L9
b L10
b.le L12
L11:
sub w2, w1, 0
sxth w2, w2
cmp w2, 0
L12:
ret
L13:
sxtw x2, w2
b L7
L14:
ret

