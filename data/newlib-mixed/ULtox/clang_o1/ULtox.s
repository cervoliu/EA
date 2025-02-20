ULtox:
.Ltmp0:
and w9, w3, #0xf
cmp w9, #0x6
b.hi .Ltmp2  // b.pmore
adrp x10, .Ltmp0
add x10, x10, #0x0
mov w8, wzr
adr x11, .Ltmp1
ldrb w12, [x10, x9]
add x11, x11, x12, lsl #2
br x11
.Ltmp1:
strh wzr, [x0, #8]
str xzr, [x0]
tbnz w3, #8, .Ltmp3
b .Ltmp4
mov w8, #0x403e // #16446
add w8, w2, w8
ldr w9, [x1]
strh w8, [x0, #8]
str w9, [x0]
ldr w9, [x1, #4]
str w9, [x0, #4]
tbnz w3, #8, .Ltmp3
b .Ltmp4
mov w8, #0x7fff // #32767
mov x9, #0x8000000000000000 // #-9223372036854775808
strh w8, [x0, #8]
str x9, [x0]
.Ltmp2:
tbz w3, #8, .Ltmp4
.Ltmp3:
ldrh w8, [x0, #8]
orr w8, w8, #0x8000
strh w8, [x0, #8]
.Ltmp4:
ret
adrp x8, .Ltmp0
ldr q0, [x8]
str q0, [x0]
tbnz w3, #8, .Ltmp3
b .Ltmp4