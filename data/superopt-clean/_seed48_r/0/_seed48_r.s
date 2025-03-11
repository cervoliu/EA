_seed48_r:
.Ltmp0:
mov x8, x0
adr x0, g_info
ldrh w9, [x8, #216]
ldur w10, [x8, #218]
strh w9, [x0]
stur w10, [x0, #2]
adr x10, g_info_2
ldrh w9, [x1]
ldr d0, [x10]
strh w9, [x8, #216]
ldrh w9, [x1, #2]
strh w9, [x8, #218]
ldrh w9, [x1, #4]
stur d0, [x8, #222]
strh w9, [x8, #220]
ret

.data
g_info:
.size g_info, 8
g_info_2:
.size g_info_2, 16