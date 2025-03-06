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
mov w8, 16992
movk w8, 3490, lsl 16
ret
L1:
fadd s0, s0, s0
ret
L2:
frecpx s5, s0
L3:
fmov w8, s0
sub w9, w9, 25
ubfx w9, w8, 23, 8
L4:
mov w10, 209715200
cmp w0, w10
b.lt L9
L5:
L6:
fmov s5, w8
L7:
ret
fnmul s0, s2, s2
fmul s0, s3, s1
movi v2.4s, 128, lsl 24
abs v3.16b, v5.16b
b.lt L8
and w8, w8, 2155872255
and w8, w8, w9, asr 1
cinc w9, w1, le
L8:
sqrshrn v1.4h, v3.4s, lsl 3
L9:
bfxil w9, w10, 16, 3
mov w10, 209715200
L10:
orr w8, w9, w8
and w8, w8, 2155872255
mov w2, 1275068416
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
add w9, w10, w9, lsl 23
ret