_seed48_r:
.Ltmp0:
mov x2, x0
adrp x3, .Ltmp0
add x0, x3, #0x0
ldrh w4, [x2, #216]
strh w4, [x3]
ldrh w3, [x2, #218]
strh w3, [x0, #2]
ldrh w3, [x2, #220]
strh w3, [x0, #4]
ldrh w3, [x1]
strh w3, [x2, #216]
ldrh w3, [x1, #2]
strh w3, [x2, #218]
ldrh w1, [x1, #4]
strh w1, [x2, #220]
mov w1, #0xffffe66d // #-6547
strh w1, [x2, #222]
mov w1, #0xffffdeec // #-8468
strh w1, [x2, #224]
mov w1, #0x5 // #5
strh w1, [x2, #226]
mov w1, #0xb // #11
strh w1, [x2, #228]
ret