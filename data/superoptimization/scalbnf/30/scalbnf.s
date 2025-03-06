L0:
L1:
L2:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L6
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b L9
frintp v4.4s, v1.4s
mov w2, 16992
ret
L3:
L4:
uxtb w1, w2
cmeq v1.2s, v0.2s, 0
L5:
mov w10, 855638016
umlal v1.4s, v0.4h, v3.4h
clz w2, w10
rev64 v5.8b, v4.8b
frintz v1.4s, v3.4s
L6:
ret
clz v3.16b, v1.16b
sxth w2, w10
fmla v5.2d, v5.2d, v0.2d
movi v2.4s, 128, lsl 24
fmls v4.8h, v5.8h, v3.8h
bfc w0, 12, 16
b.lt L7
and w8, w8, w9, asr 1
fminnmp v4.4s, v3.4s, v2.4s
fnmul s0, s4, s3
L7:
L8:
L9:
mov w10, -64
L10:
add w9, w10, w9, lsl 23
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
orr w8, w9, w8
and w10, w8, 2155872255
ret