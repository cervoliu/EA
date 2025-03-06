L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
csetm w0, hi
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L9
uqshrn v0.4h, v0.4s, asr 7
ret
fcmgt s0, s0, s0
sxtb x1, w0
L2:
L3:
fminnmv h1, v5.8h
cmp w9, 23
L4:
cmp w0, w10
mov w10, 209715200
b.lt L8
fdiv s3, s3, s2
bics x1, x0, x0, asr 23
L5:
L6:
ret
clz v3.16b, v1.16b
b.lt L4
uxth w2, w10
movi v2.4s, 128, lsl 24
fcmeq s2, s3, s1
cmn w9, 1
and w8, w8, w9, asr 1
L7:
L8:
fmaxnmp v2.2s, v0.2s, v3.2s
L9:
mov w10, 209715200
L10:
orr w1, w9, w8
add w9, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
and w8, w8, 2155872255
ret