ldrsh w15, [x1, 4]
ldrsh w8, [x0, 222]
ldrsh w10, [x1, 2]
ldursw x9, [x1]
and x12, x8, 65535
ldrh w11, [x0, 228]
and x13, x9, 65535
madd x11, x13, x12, x11
mul x12, x10, x12
add x12, x12, x11, lsr 16
ldrsh w16, [x0, 226]
ldrh w14, [x0, 224]
mul w10, w14, w10
madd w8, w15, w8, w10
madd w8, w16, w13, w8
madd x10, x14, x13, x12
add w8, w8, w10, lsr 16
strh w11, [x1]
strh w8, [x1, 4]
strh w10, [x1, 2]
L0: