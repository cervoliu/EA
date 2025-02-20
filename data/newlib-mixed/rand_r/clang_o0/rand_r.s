rand_r:
sub sp, sp, #0x20
str x0, [sp, #24]
ldr x8, [sp, #24]
ldr w8, [x8]
str x8, [sp, #8]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
mov x8, #0x5987 // #22919
movk x8, #0x1234, lsl #16
str x8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
mov x10, #0xf31d // #62237
movk x10, #0x1, lsl #16
sdiv x8, x8, x10
str x8, [sp, #16]
ldr x8, [sp, #8]
ldr x9, [sp, #16]
mul x9, x9, x10
subs x9, x8, x9
mov x8, #0x41a7 // #16807
mul x8, x8, x9
ldr x10, [sp, #16]
mov x9, #0xb14 // #2836
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #8]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #8]
mov x9, #0x7fffffff // #2147483647
add x8, x8, x9
str x8, [sp, #8]
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #8]
ldr x9, [sp, #24]
str w8, [x9]
ldr x8, [sp, #8]
and x8, x8, #0x7fffffff
mov w0, w8
add sp, sp, #0x20
ret