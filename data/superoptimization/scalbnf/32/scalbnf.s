L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L9
frintp v4.4s, v1.4s
mov w2, 16992
ret
L2:
uxtb w1, w10
fmls v1.2s, v1.2s, v5.2s
movz w8, 3490, lsl 16
L3:
L4:
frinta v4.4s, v5.4s
bics x1, x0, x0, asr 23
cmp w0, w10
cmlt v5.2s, v0.2s, 0
L5:
L6:
ret
rev16 v3.16b, v1.16b
sxth w2, w10
movi v2.4s, 128, lsl 24
fcmeq s2, s3, s1
cmn w9, 1
b.lt L4
fmov x8, d1
and w8, w8, w9, asr 1
L7:
L8:
L9:
mov w10, -64
L10:
eor w8, w8, 2155872255
add w9, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
ret