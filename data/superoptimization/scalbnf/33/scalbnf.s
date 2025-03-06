L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L9
frintp v4.4s, v1.4s
mov w8, 16992
L1:
ret
L2:
L3:
fmls v2.2s, v1.2s, v0.2s
add x1, x9, 0, lsl 12
orn x1, x0, x0, asr 23
add w9, w10, w9, lsl 23
fmin d3, d3, d1
L4:
L5:
L6:
ret
and w8, w8, w9, asr 1
fmaxnmv s2, v0.4s
fcmeq s2, s3, s1
faddp v2.4h, v4.4h, v5.4h
frintn v5.4s, v2.4s
movi v2.4s, 128, lsl 24
not v3.16b, v2.16b
cmn w9, 1
facgt s5, s1, s3
fabs d4, d4
L7:
L8:
L9:
mov w10, 209715200
L10:
bic w8, w8, 2155872255
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret