ldrsh w8, [x0, 222]
ldurh w9, [x1]
ldrsh w10, [x1, 2]
ands x15, x10, 65535
ldrsh w16, [x0, 226]
ldrh w14, [x0, 224]
mul w10, w14, w10
ldrh w11, [x0, 228]
ands x12, x8, 65535
madd x11, x9, x12, x11
mul x12, x15, x12
add x12, x12, x11, lsr 16
strh w11, [x1]
ldrh w15, [x1, 4]
madd w8, w15, w8, w10
madd w8, w16, w9, w8
L0:
madd x10, x14, x9, x12
adds w8, w8, w10, asr 16
strh w8, [x1, 4]
strh w10, [x1, 2]