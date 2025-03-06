L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L9
mov w2, 16992
frintp v4.4s, v1.4s
ret
uxtb w1, w1
fmls v1.2s, v1.2s, v5.2s
L2:
L3:
L4:
movn w8, 3490, lsl 16
frinta v4.4s, v5.4s
cmp w0, w10
orr x1, x0, x0, asr 23
cmlt v5.2s, v0.2s, 0
L5:
L6:
ret
cinv w0, w0, gt
sxtb w2, w10
movi v2.4s, 128, lsl 24
rev16 v3.16b, v1.16b
cmn w9, 1
b.lt L4
sqshrn2 v2.4s, v2.2d, lsl 23
fmov x8, d1
L7:
L8:
L9:
L10:
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret