fxn1:
dup     v1.16b, wzr
stp     q1, q1, [x0]
stp     q1, q1, [x0, #32]
stp     q1, q1, [x0, #64]
str     q1, [x0, #96]
str     xzr, [x0, #112]
ret
