__buf_init:
add x2, x0, #0x258
ldp w4, w3, [x0, #12]
add w1, w1, w4
sub w1, w1, #0x1
asr w1, w1, w3
cmp w1, #0x6
mov w3, #0x6 // #6
csel w1, w1, w3, ge // ge = tcont
str w1, [x0, #596]
stp x2, x2, [x2]
ret