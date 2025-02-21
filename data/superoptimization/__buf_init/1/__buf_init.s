ldnp w9, w10, [x0, 12]
sub w9, w9, 1
asr w9, w9, w10
cmp w9, 3
add x10, x0, 600
mov w8, 6
csel w8, w9, w8, gt
str x10, [x0, 608]
str x10, [x0, 600]
str w8, [x0, 596]
L0: