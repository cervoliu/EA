stpcpy:
bti c
and x2, x1, #0xfffffffffffffff0
ld1 {v0.16b}, [x2]
cmeq v1.16b, v0.16b, #0
lsl x5, x1, #2
shrn v2.8b, v1.8h, #4
fmov x4, d2
lsr x4, x4, x5
cbnz x4, .Ltmp0
ldr q0, [x2, #16]!
cmeq v1.16b, v0.16b, #0
shrn v2.8b, v1.8h, #4
fmov x4, d2
cbz x4, .Ltmp5
rbit x4, x4
sub x5, x2, x1
clz x4, x4
add x4, x5, x4, lsr #2
tbz w4, #4, .Ltmp1
sub x5, x4, #0xf
ldr q0, [x1]
ldr q1, [x1, x5]
str q0, [x0]
str q1, [x0, x5]
add x0, x0, x4
ret
.Ltmp0:
rbit x4, x4
clz x4, x4
lsr x4, x4, #2
.Ltmp1:
tbz w4, #3, .Ltmp2
sub x5, x4, #0x7
ldr x6, [x1]
ldr x7, [x1, x5]
str x6, [x0]
str x7, [x0, x5]
add x0, x0, x4
ret
nop
nop
nop
.Ltmp2:
subs x5, x4, #0x3
b.cc .Ltmp3  // b.lo, b.ul, b.last
ldr w6, [x1]
ldr w7, [x1, x5]
str w6, [x0]
str w7, [x0, x5]
add x0, x0, x4
ret
.Ltmp3:
cbz x4, .Ltmp4
ldrh w6, [x1]
strh w6, [x0]
.Ltmp4:
strb wzr, [x0, x4]
add x0, x0, x4
ret
nop
nop
.Ltmp5:
sub x5, x1, x0
ldr q1, [x1]
sub x3, x2, x5
str q1, [x0]
.Ltmp6:
str q0, [x3], #32
ldr q0, [x2, #16]
cmeq v1.16b, v0.16b, #0
umaxp v2.16b, v1.16b, v1.16b
fmov x4, d2
cbnz x4, .Ltmp7
stur q0, [x3, #-16]
ldr q0, [x2, #32]!
cmeq v1.16b, v0.16b, #0
umaxp v2.16b, v1.16b, v1.16b
fmov x4, d2
cbz x4, .Ltmp6
add x3, x3, #0x10
.Ltmp7:
shrn v2.8b, v1.8h, #4
fmov x4, d2
sub x3, x3, #0x1f
rbit x4, x4
clz x4, x4
lsr x4, x4, #2
add x3, x3, x4
ldr q0, [x3, x5]
str q0, [x3]
add x0, x3, #0xf
ret