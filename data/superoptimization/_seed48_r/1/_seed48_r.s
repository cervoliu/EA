L2:
L3:
mov x8, x0
adr x0, L0
ldur w10, [x8, 218]
ldrh w9, [x8, 216]
strh w9, [x0]
stur w10, [x0, 2]
adr x10, L1
ldrh w9, [x1]
str d0, [x10]
strh w9, [x8, 216]
ldrh w9, [x1, 2]
strh w9, [x8, 218]
ldrh w9, [x1, 4]
strh w9, [x8, 220]
stur d0, [x8, 222]
.data
L0:
.size L0, 0
L1:
.size L1, 1