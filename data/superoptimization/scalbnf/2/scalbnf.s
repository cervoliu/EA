L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L10
lsr w9, w9, 23
cmp w9, 255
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
fmov s1, w8
fmul s0, s0, s1
ret
L1:
fadd s0, s0, s0
ret
L2:
ubfx w9, w8, 23, 8
b L4
L3:
fmov w8, s0
ubfx w9, w8, 23, 8
sub w9, w9, 25
L4:
mov w10, 50001
cmp w0, w10
b.ge L5
cmp w9, 255
b.lt L7
L5:
movk w8, 29001, lsl 16
mov w8, 62154
L6:
fmov s1, w8
ret
mov v3.16b, v1.16b
bit v3.16b, v0.16b, v2.16b
fmul s0, s3, s1
movi v2.4s, 128, lsl 24
L7:
cmp w9, 1
b.lt L8
and w8, w8, 2155872255
orr w8, w8, w9, lsl 23
fmov s0, w8
ret
L8:
cmn w9, 23
b.gt L9
mov w8, 16992
movk w8, 3490, lsl 16
b L6
L9:
mov w10, 209715200
and w8, w8, 2155872255
add w9, w10, w9, lsl 23
orr w8, w9, w8
mov w9, 855638016
fmov s0, w8
fmov s1, w9
fmul s0, s0, s1
L10:
ret