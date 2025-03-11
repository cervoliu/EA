__dorand48:
ldrh w8, [x0, #222]
ldrh w9, [x1]
ldrh w10, [x1, #2]
ldrh w11, [x0, #228]
and x12, x8, #0xffff
and x13, x9, #0xffff
ldrh w14, [x0, #224]
and x15, x10, #0xffff
ldrh w16, [x0, #226]
madd x11, x13, x12, x11
mul x12, x15, x12
ldrh w15, [x1, #4]
mul w10, w14, w10
and x14, x14, #0xffff
add x12, x12, x11, lsr #16
madd w8, w15, w8, w10
strh w11, [x1]
madd x10, x14, x13, x12
madd w8, w16, w9, w8
add w8, w8, w10, lsr #16
strh w10, [x1, #2]
strh w8, [x1, #4]
ret