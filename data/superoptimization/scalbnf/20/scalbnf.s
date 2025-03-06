fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
cset w0, hi
mov w8, 1275068416
fmov s1, w8
mov w8, -50001
cmp w0, w8
fmul s0, s0, s1
b.gt L3
L0:
L1:
fmin d4, d3, d0
ushr v2.4h, v4.4h, lsl 7
L2:
sbfm w8, w10, 12, 16
L3:
L4:
uaddlp v2.8h, v1.16b
L5:
mov w10, 0
cmn w0, w10
mov w10, -2
b L9
L6:
ursqrte v2.4s, v2.4s
L7:
ret
mov v3.16b, v1.16b
fmul s3, s5, s1
frintn v3.2d, v5.2d
movi v2.4s, 128, lsl 24
sqshrun v4.8b, v0.8h, lsl 5
fcmle v2.4h, v2.4h, 0
and w1, w8, w9, asr 1
sqshrun2 v4.8h, v5.4s, lsr 4
L8:
L9:
L10:
and w8, w8, 2155872255
eor w9, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
rorv w9, w0, w8