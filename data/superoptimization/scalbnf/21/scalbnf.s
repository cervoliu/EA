L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L8
b.hs L1
mov w8, 1275068416
csetm w0, hi
fmov s1, w8
mov w8, -50001
fmul s0, s0, s1
cmp w0, w8
b.gt L4
fcmeq v0.2d, v0.2d, 0
mov w8, 16992
L1:
ret
umlal v1.2d, v5.2s, v0.2s[0]
L2:
fcmge v2.4h, v5.4h, 0
fmul v5.2d, v3.2d, v1.2d
L3:
L4:
L5:
mov w10, 209715200
cmp w0, w10
b.lt L9
adds x2, x0, 48
L6:
L7:
L8:
ret
mvn v3.8b, v3.8b
rev64 x0, x1
fmul s0, s3, s1
cmn w9, 1
clz v3.16b, v1.16b
b.gt L10
msub w0, w1, w10, w2
and w8, w8, 2155872255
subhn v0.2s, v0.2d, v0.2d
cmlt v0.16b, v3.16b, 0
L9:
mov w10, 209715200
L10:
add w9, w10, w9, lsl 23
and w8, w8, 2155872255
orr w8, w9, w8
bics w0, w8, w8
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret