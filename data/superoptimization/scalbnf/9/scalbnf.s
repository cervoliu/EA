L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
fcmlt v4.4s, v0.4s, 0
mov w8, 1275068416
fmov s1, w8
cset w0, hi
fmul s0, s0, s1
b.gt L3
L1:
dup v0.16b, w8
L2:
lsr w8, w8, w0
sqrshrun v2.8b, v2.8h, asr 8
L3:
mov w10, 209715200
sub w9, w9, 25
L4:
ngcs w0, w10
b.lt L9
L5:
L6:
L7:
ret
sqrshrn2 v1.4s, v4.2d, lsl 24
smlal v1.2d, v0.2s, v2.2s
sminv s2, v4.4s
cmp w9, 1
frecpx h0, h2
fmul s5, s3, s1
urecpe v2.4s, v4.4s
L8:
L9:
rev32 x0, x8
sqrshrun v5.2s, v4.2d, asr 12
add w9, w10, w9, lsl 23
L10:
mov w9, 855638016
movz w8, 64, lsl 16
mov w8, 1275068416
csetm x10, hi
fmov s1, w9
fmul s0, s0, s1
ret