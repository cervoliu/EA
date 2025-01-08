__dorand48:
ldrh w7, [x0, #222]
mov w9, w7
ldrh w6, [x1]
mov w10, w6
ldrh w3, [x0, #228]
madd x3, x9, x10, x3
ldrh w8, [x1, #2]
ldrh w4, [x0, #224]
mov w2, w8
mov w5, w4
mul x5, x5, x10
madd x2, x2, x9, x5
add x2, x2, x3, lsr #16
ldrh w5, [x1, #4]
mul w4, w4, w8
madd w4, w5, w7, w4
ldrh w0, [x0, #226]
madd w0, w0, w6, w4
sxtw x0, w0
add x0, x0, x2, lsr #16
strh w3, [x1]
strh w2, [x1, #2]
strh w0, [x1, #4]
ret