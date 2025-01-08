__dorand48:
ldrh w4, [x0, #224]
ldrh w6, [x1]
ldrh w3, [x1, #2]
ldrh w2, [x0, #222]
ldrh w7, [x0, #228]
ldrh w5, [x1, #4]
ldrh w0, [x0, #226]
mul w8, w4, w3
umull x4, w6, w4
umaddl x3, w2, w3, x4
madd w4, w5, w2, w8
umaddl x2, w2, w6, x7
madd w0, w0, w6, w4
strh w2, [x1]
add x2, x3, x2, lsr #16
strh w2, [x1, #2]
sxtw x0, w0
add x2, x0, x2, lsr #16
strh w2, [x1, #4]
ret