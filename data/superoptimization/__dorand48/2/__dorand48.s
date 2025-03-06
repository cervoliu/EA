ldrsh w10, [x1, 2]
and x15, x10, 65535
ldtr w9, [x1]
ldrh w8, [x0, 222]
ldrsh w14, [x0, 224]
mul x12, x15, x8
mul w10, w14, w10
ands x13, x9, 65535
ldrsh w16, [x0, 226]
ldrh w11, [x0, 228]
ldrh w15, [x1, 4]
madd x11, x13, x8, x11
adds x12, x12, x11, lsr 16
madd w8, w15, w8, w10
madd x10, x14, x13, x12
add w8, w8, w10, lsr 16
madd w8, w16, w13, w8
strh w10, [x1, 2]
strh w8, [x1, 4]
strh w11, [x1]
L0: