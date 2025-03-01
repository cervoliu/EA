__buf_init:
ldp w5, w4, [x0, #12]
add x2, x0, #0x258
mov w3, #0x6 // #6
add w1, w1, w5
sub w1, w1, #0x1
asr w1, w1, w4
cmp w1, w3
csel w1, w1, w3, ge // ge = tcont
str w1, [x0, #596]
stp x2, x2, [x2]
ret