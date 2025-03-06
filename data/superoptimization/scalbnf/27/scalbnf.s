L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
mov w8, 1275068416
csetm w0, hi
fmov s1, w8
fmul s0, s0, s1
b.gt L9
fcmgt s0, s0, s0
mov w2, 16992
ret
L2:
cls v0.8h, v4.8h
L3:
shsub v4.4s, v4.4s, v0.4s
saddw2 v0.8h, v3.8h, v5.16b
L4:
fmaxnmp v4.4h, v3.4h, v1.4h
mov w10, 209715200
bics x1, x0, x0, asr 23
L5:
L6:
ret
uxth w2, w10
clz v3.16b, v1.16b
movi v2.4s, 128, lsl 24
fcmeq s2, s3, s1
cmn w9, 1
b.lt L7
fdiv s4, s5, s5
fmax s4, s5, s3
uminp v4.8b, v0.8b, v2.8b
L7:
L8:
saddlv d2, v5.4s
L9:
movz w8, 3490, lsl 16
mov w10, 209715200
L10:
orr w8, w9, w8
add w9, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret