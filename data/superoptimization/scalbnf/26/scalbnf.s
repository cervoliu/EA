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
fmaxnm s0, s0, s0
ret
L2:
L3:
fminnm d3, d3, d1
srsra v2.4s, v3.4s, lsl 3
L4:
mov w10, 209715200
bics x1, x0, x0, asr 23
L5:
L6:
ret
sqshrn v3.8b, v5.8h, asr 3
clz v3.16b, v1.16b
movi v2.4s, 128, lsl 24
cmn w0, 1
b.lt L7
and w8, w8, w9, asr 1
L7:
L8:
L9:
mov w10, 209715200
movk w8, 3490, lsl 16
L10:
orr w8, w9, w8
add w0, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret