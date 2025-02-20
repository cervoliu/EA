gmtime_r:
sub sp, sp, #0x70
str x0, [sp, #104]
str x1, [sp, #96]
ldr x8, [sp, #104]
ldr x8, [x8]
str x8, [sp, #72]
ldr x8, [sp, #72]
mov x10, #0x5180 // #20864
movk x10, #0x1, lsl #16
sdiv x8, x8, x10
mov x9, #0xfa6c // #64108
movk x9, #0xa, lsl #16
add x8, x8, x9
str x8, [sp, #88]
ldr x8, [sp, #72]
sdiv x9, x8, x10
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #80]
ldr x8, [sp, #80]
subs x8, x8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #80]
mov x9, #0x5180 // #20864
movk x9, #0x1, lsl #16
add x8, x8, x9
str x8, [sp, #80]
ldr x8, [sp, #88]
subs x8, x8, #0x1
str x8, [sp, #88]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #80]
mov x10, #0xe10 // #3600
sdiv x8, x8, x10
ldr x9, [sp, #96]
str w8, [x9, #8]
ldr x8, [sp, #80]
sdiv x9, x8, x10
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #80]
ldr x8, [sp, #80]
mov x10, #0x3c // #60
sdiv x8, x8, x10
ldr x9, [sp, #96]
str w8, [x9, #4]
ldr x8, [sp, #80]
sdiv x9, x8, x10
mul x9, x9, x10
subs x8, x8, x9
ldr x9, [sp, #96]
str w8, [x9]
ldr x8, [sp, #88]
add x8, x8, #0x3
mov x10, #0x7 // #7
sdiv x9, x8, x10
mul x9, x9, x10
subs x9, x8, x9
mov w8, w9
str w9, [sp, #64]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #64]
add w8, w8, #0x7
str w8, [sp, #64]
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #64]
ldr x9, [sp, #96]
str w8, [x9, #24]
ldr x8, [sp, #88]
subs x8, x8, #0x0
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #88]
str x8, [sp, #24]
b .Ltmp6
.Ltmp5:
ldr x8, [sp, #88]
mov x9, #0x3ab0 // #15024
movk x9, #0x2, lsl #16
subs x8, x8, x9
str x8, [sp, #24]
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #24]
mov x10, #0x3ab1 // #15025
movk x10, #0x2, lsl #16
sdiv x8, x8, x10
str w8, [sp, #68]
ldr x8, [sp, #88]
ldrsw x9, [sp, #68]
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #32]
ldr x8, [sp, #32]
ldr x9, [sp, #32]
mov x10, #0x5b4 // #1460
udiv x9, x9, x10
subs x8, x8, x9
ldr x9, [sp, #32]
mov x10, #0x8eac // #36524
udiv x9, x9, x10
add x8, x8, x9
ldr x9, [sp, #32]
mov x10, #0x3ab0 // #15024
movk x10, #0x2, lsl #16
udiv x9, x9, x10
subs x8, x8, x9
mov x9, #0x16d // #365
udiv x8, x8, x9
str w8, [sp, #56]
ldr x8, [sp, #32]
ldr w10, [sp, #56]
mov w9, #0x16d // #365
mul w9, w9, w10
ldr w10, [sp, #56]
mov w11, #0x4 // #4
udiv w10, w10, w11
add w9, w9, w10
ldr w10, [sp, #56]
mov w11, #0x64 // #100
udiv w10, w10, w11
subs w9, w9, w10
subs x8, x8, x9
str w8, [sp, #52]
ldr w8, [sp, #52]
mov w11, #0x5 // #5
mul w9, w11, w8
mov w8, #0x2 // #2
add w9, w9, #0x2
mov w10, #0x99 // #153
udiv w9, w9, w10
str w9, [sp, #48]
ldr w9, [sp, #52]
ldr w12, [sp, #48]
mul w10, w10, w12
add w10, w10, #0x2
udiv w10, w10, w11
subs w9, w9, w10
add w9, w9, #0x1
str w9, [sp, #44]
ldr w9, [sp, #48]
subs w9, w9, #0xa
cset w9, cc // cc = lo, ul, last
and w10, w9, #0x1
mov w9, #0xfffffff6 // #-10
ands w10, w10, #0x1
csel w9, w8, w9, ne // ne = any
ldr w8, [sp, #48]
add w8, w8, w9
str w8, [sp, #48]
ldr w8, [sp, #56]
add w8, w8, #0x0
ldr w9, [sp, #68]
mov w10, #0x190 // #400
mul w9, w9, w10
add w8, w8, w9
ldr w9, [sp, #48]
subs w9, w9, #0x1
cset w9, ls // ls = plast
and w9, w9, #0x1
add w8, w8, w9
str w8, [sp, #60]
ldr w8, [sp, #52]
subs w8, w8, #0x132
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #52]
subs w8, w8, #0x132
str w8, [sp, #20]
b .Ltmp12
.Ltmp8:
ldr w8, [sp, #52]
add w8, w8, #0x1f
add w8, w8, #0x1c
str w8, [sp, #16]
ldr w8, [sp, #56]
mov w10, #0x4 // #4
udiv w9, w8, w10
mul w9, w9, w10
subs w8, w8, w9
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp10
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #56]
mov w10, #0x64 // #100
udiv w9, w8, w10
mul w9, w9, w10
subs w8, w8, w9
subs w8, w8, #0x0
cset w8, ne // ne = any
mov w9, #0x1 // #1
str w9, [sp, #12]
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #56]
mov w10, #0x190 // #400
udiv w9, w8, w10
mul w9, w9, w10
subs w8, w8, w9
subs w8, w8, #0x0
cset w8, eq // eq = none
str w8, [sp, #12]
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #16]
ldr w9, [sp, #12]
and w9, w9, #0x1
add w8, w8, w9
str w8, [sp, #20]
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #20]
ldr x9, [sp, #96]
str w8, [x9, #28]
ldr w8, [sp, #60]
subs w8, w8, #0x76c
ldr x9, [sp, #96]
str w8, [x9, #20]
ldr w8, [sp, #48]
ldr x9, [sp, #96]
str w8, [x9, #16]
ldr w8, [sp, #44]
ldr x9, [sp, #96]
str w8, [x9, #12]
ldr x8, [sp, #96]
str wzr, [x8, #32]
ldr x0, [sp, #96]
add sp, sp, #0x70
ret