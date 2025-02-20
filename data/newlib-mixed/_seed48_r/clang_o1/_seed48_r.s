_seed48_r:
.Ltmp0:
mov x8, x0
adrp x0, .Ltmp0
add x0, x0, #0x0
ldrh w9, [x8, #216]
ldur w10, [x8, #218]
strh w9, [x0]
stur w10, [x0, #2]
mov x10, #0xe66d // #58989
ldrh w9, [x1]
movk x10, #0xdeec, lsl #16
movk x10, #0x5, lsl #32
movk x10, #0xb, lsl #48
strh w9, [x8, #216]
ldrh w9, [x1, #2]
strh w9, [x8, #218]
ldrh w9, [x1, #4]
stur x10, [x8, #222]
strh w9, [x8, #220]
ret