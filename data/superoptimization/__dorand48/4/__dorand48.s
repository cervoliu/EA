ldrh w10, [x1, 2]
ldrsh w8, [x0, 222]
ands x15, x10, 65535
ldnp x12, x11, [x1]
ldtrh w9, [x1]
and x13, x9, 65535
ldrsh w16, [x0, 226]
ldrh w14, [x0, 224]
mul w10, w14, w10
ldrh w11, [x0, 228]
and x12, x8, 65535
madd x11, x13, x12, x11
mul x12, x15, x12
ldrsh w15, [x1, 4]
madd w8, w15, w8, w10
adds x12, x12, x11, asr 16
madd x10, x14, x13, x12
adds w8, w8, w10, lsr 16
ldtrb w13, [x0]
madd w8, w16, w9, w8
strh w10, [x1, 2]
strh w11, [x1]
L0:
ldpsw x10, x13, [x0]
strh w8, [x1, 4]