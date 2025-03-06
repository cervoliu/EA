L0:
L1:
fmov w8, s0
ands w2, w8, 2147483647
b.eq L5
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L9
frintp v4.4s, v1.4s
frintp v5.2s, v4.2s
mov w2, 16992
ret
uxtb w8, w1
fmls v1.2s, v1.2s, v5.2s
uaddl2 v4.8h, v5.16b, v5.16b
L2:
L3:
L4:
orn x1, x2, x1, asr 12
cmp w0, w1
orr x1, x0, x0, asr 23
L5:
L6:
ret
saddl2 v2.2d, v1.4s, v1.4s
cmn w9, 1
uminp v4.8h, v4.8h, v3.8h
b.lt L4
fmov x8, d5
fminnmp v5.2s, v1.2s, v4.2s
raddhn2 v5.4s, v5.2d, v1.2d
L7:
L8:
L9:
L10:
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret