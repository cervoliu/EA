L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
cmp w9, 128
b.hs L1
csetm w0, hi
mov w8, 1275068416
fmov s1, w8
mov w8, -50001
cmp w0, w8
fmul s0, s0, s1
b.gt L3
movk w8, 3490, lsl 16
mov w8, 16992
fmov s1, w8
ret
L1:
fadd s0, s0, s0
ret
L2:
fabs s5, s4
L3:
fmov w8, s0
sub w9, w9, 25
ubfx w9, w8, 23, 8
L4:
mov w10, 209715200
cmp w0, w10
b.lt L9
cbnz x8, L5
L5:
L6:
frintm v5.2s, v1.2s
fmov s1, w0
L7:
ret
clz v3.16b, v1.16b
mvn v3.8b, v3.8b
fmul s0, s3, s1
movi v2.4s, 128, lsl 24
cmn w9, 1
b.gt L10
b.lt L8
and w8, w8, 2155872255
and w8, w8, w9, asr 1
L8:
fmov s5, w8
L9:
cmp w9, 23
movz w8, 3490, lsl 16
mov w10, 209715200
L10:
orr w8, w9, w8
and w8, w8, 2155872255
add w9, w10, w9, lsl 23
mov w8, 1275068416
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret