__buf_init:
ldp w9, w10, [x0, #12]
mov w8, #0x6 // #6
add w9, w1, w9
sub w9, w9, #0x1
asr w9, w9, w10
add x10, x0, #0x258
cmp w9, #0x6
csel w8, w9, w8, gt
str x10, [x0, #608]
str x10, [x0, #600]
str w8, [x0, #596]
ret