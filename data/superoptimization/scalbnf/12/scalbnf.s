L0:
L1:
mov w8, 1275068416
fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
mov w8, 1275068416
csetm w0, hi
fmov s1, w8
mov w8, -50001
fmul s0, s0, s1
b.gt L3
fmov s1, w8
ret
frintn v0.4s, v2.4s
L2:
L3:
bfi w9, w8, 23, 6
L4:
fmov s1, w0
mov w10, 209715200
cmp w0, w10
fmov w8, s0
b.lt L9
frinti v5.2d, v0.2d
L5:
L6:
L7:
ret
fsqrt h0, h2
fcmlt v0.2s, v1.2s, 0
fcmlt v5.4s, v2.4s, 0
and w8, w8, w9, asr 1
L8:
L9:
uqxtn2 v1.16b, v1.8h
L10:
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret