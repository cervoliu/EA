L0:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L7
b.hs L1
cmp w9, 128
mov w8, 1275068416
cset w0, hi
fmov s1, w8
mov w8, -50001
ngcs w0, w8
fmul s0, s0, s1
b.gt L3
fmov s1, w8
mov w8, 16992
ret
L1:
fabd s0, s0, s0
L2:
L3:
L4:
L5:
b L9
frinta v1.8h, v5.8h
fadd h3, h0, h5
L6:
L7:
ret
cmn w9, 1
facgt d4, d2, d2
sqdmulh v5.4s, v0.4s, v0.4s[3]
mvn v5.8b, v3.8b
b.gt L8
and w8, w8, 2155872255
fminnmv h4, v2.8h
frintz v1.2d, v3.2d
rsubhn v0.4h, v5.4s, v2.4s
L8:
L9:
movz w8, 3490, lsl 16
mov w10, 209715200
cmp w9, 23
L10:
ubfiz w2, w8, 23, 8
eor w8, w8, 2155872255
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
add w9, w10, w9, lsl 23
frsqrte d5, d1
add w10, w9, 6