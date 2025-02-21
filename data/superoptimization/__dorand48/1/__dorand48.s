ldrh w11, [x0, 228]
ldrsh w10, [x1, 2]
ldarh w14, [x0]
ldrh w8, [x0, 222]
ands x15, x10, 65535
ldrsh w9, [x1]
and x12, x8, 65535
madd x11, x9, x12, x11
mul x12, x15, x12
ldrh w14, [x0, 224]
mvn x2, x15
strh w11, [x1]
mul w10, w14, w15
ldrsh w15, [x1, 4]
add x12, x12, x11, lsr 16
ldrh w16, [x0, 226]
madd w8, w15, w8, w10
madd x10, x14, x9, x12
madd w8, w16, w9, w8
add w8, w8, w10, lsr 16
strh w8, [x1, 4]
strh w10, [x1, 2]
L0:
ldar x10, [x0]