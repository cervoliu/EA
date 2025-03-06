L0:
L1:
fmov w8, s0
ands w9, w8, 2147483647
b.eq L5
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.lo L10
ret
sri v3.4h, v5.4h, lsr 7
sshll v5.8h, v5.8b, asr 3
L2:
L3:
facge h5, h4, h2
uxtb w1, w8
L4:
bics x1, x0, x0, asr 23
rev64 x1, x2
ret
L5:
L6:
ret
cmn w1, 1
mla v4.8b, v0.8b, v1.8b
clz v2.16b, v4.16b
uqadd v3.4h, v2.4h, v2.4h
sxth w2, w0
frintz v5.2s, v0.2s
umin v3.2s, v1.2s, v4.2s
L7:
L8:
orr w8, w8, 2155872255
L9:
mov w10, -16
add w9, w10, w9, lsl 23
L10:
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1