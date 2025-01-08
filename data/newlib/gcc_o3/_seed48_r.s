_seed48_r:
.Ltmp0:
mov x2, x0
adrp x3, .Ltmp0
adrp x4, .Ltmp0
add x0, x3, #0x0
ldr w5, [x2, #216]
ldr d31, [x4]
ldrh w4, [x2, #220]
str w5, [x3]
strh w4, [x0, #4]
ldrh w3, [x1]
strh w3, [x2, #216]
ldrh w3, [x1, #2]
strh w3, [x2, #218]
ldrh w1, [x1, #4]
strh w1, [x2, #220]
stur d31, [x2, #222]
ret