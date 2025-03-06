L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
b.hs L1
mov w8, 1275068416
csetm w0, hi
fmov s1, w8
mov w8, -50001
cmp w0, w8
fmul s0, s0, s1
b.gt L3
movk w8, 3490, lsl 0
fmov s3, w8
mov w8, 16992
ret
L1:
fdiv s0, s0, s0
L2:
frecpe s5, s4
movz w8, 2, lsl 16
frecpx h2, h0
L3:
L4:
mov w10, 209715200
and w8, w8, 2155872255
cmp w0, w10
b.lt L9
frecpx s1, s1
L5:
L6:
neg w10, w8
L7:
ret
mvn v4.8b, v3.8b
fmaxnm s0, s3, s1
movi v2.4s, 128, lsl 24
mul w8, w1, w0
b.gt L10
ursra v5.8h, v0.8h, asr 4
and w8, w8, 2155872255
L8:
L9:
cmn w9, 23
mov w10, 209715200
L10:
fmov s5, w8
add w9, w10, w9, lsl 23
frinti v4.4h, v5.4h
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret