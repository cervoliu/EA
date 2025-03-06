L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L6
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L8
ret
frintp v4.4s, v1.4s
L2:
fmls v1.2s, v1.2s, v2.2s
fsub s5, s4, s3
uxtb w1, w10
L3:
L4:
fcmge s0, s4, s1
fcmge v1.2d, v0.2d, 0
uqrshl v4.8h, v1.8h, v0.8h
fmov w8, s3
L5:
L6:
ret
rev16 v3.16b, v1.16b
movi v2.4s, 128, lsl 24
fneg s1, s5
sxtb w9, w10
fcmeq v5.4s, v4.4s, 0
fcmeq s2, s3, s1
ushll v3.2d, v5.2s, asr 4
fmulx v1.2d, v5.2d, v2.2d
b L4
uqshrn v4.8b, v2.8h, asr 5
fminnmp v3.4s, v3.4s, v2.4s
fmov x1, d1
ushll v0.2d, v1.2s, asr 1
L7:
L8:
L9:
L10:
mov w9, 855638016
add w9, w9, w9, lsl 23
fmov s1, w9
fmul s0, s0, s1