__call_exitprocs:
.Ltmp0:
sub sp, sp, #0x50
stp x29, x30, [sp, #64]
add x29, sp, #0x40
stur w0, [x29, #-4]
stur x1, [x29, #-16]
b .Ltmp1
.Ltmp1:
adrp x9, .Ltmp0
adrp x8, .Ltmp0
add x8, x8, #0x0
ldr x9, [x9]
stur x9, [x29, #-24]
str x8, [sp, #32]
b .Ltmp2
.Ltmp2:
ldur x8, [x29, #-24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp27
b .Ltmp3
.Ltmp3:
ldur x8, [x29, #-24]
add x8, x8, #0x110
str x8, [sp, #24]
ldur x8, [x29, #-24]
ldr w8, [x8, #8]
subs w8, w8, #0x1
str w8, [sp, #20]
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #20]
subs w8, w8, #0x0
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp26
b .Ltmp5
.Ltmp5:
ldr w9, [sp, #20]
mov w8, #0x1 // #1
lsl w8, w8, w9
str w8, [sp, #16]
ldur x8, [x29, #-16]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
add x8, x8, #0x100
ldrsw x9, [sp, #20]
ldr x8, [x8, x9, lsl #3]
ldur x9, [x29, #-16]
subs x8, x8, x9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
b .Ltmp25
.Ltmp9:
ldur x8, [x29, #-24]
add x8, x8, #0x10
ldrsw x9, [sp, #20]
ldr x8, [x8, x9, lsl #3]
str x8, [sp, #8]
ldr w8, [sp, #20]
ldur x9, [x29, #-24]
ldr w9, [x9, #8]
subs w9, w9, #0x1
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldur x9, [x29, #-24]
ldr w8, [x9, #8]
subs w8, w8, #0x1
str w8, [x9, #8]
b .Ltmp12
.Ltmp11:
ldur x8, [x29, #-24]
add x9, x8, #0x10
ldrsw x10, [sp, #20]
mov x8, xzr
str x8, [x9, x10, lsl #3]
b .Ltmp12
.Ltmp12:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp14
b .Ltmp13
.Ltmp13:
b .Ltmp25
.Ltmp14:
ldur x8, [x29, #-24]
ldr w8, [x8, #8]
str w8, [sp, #4]
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
ldr x8, [sp, #24]
ldr w8, [x8, #512]
ldr w9, [sp, #16]
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
ldr x8, [sp, #8]
blr x8
b .Ltmp21
.Ltmp17:
ldr x8, [sp, #24]
ldr w8, [x8, #516]
ldr w9, [sp, #16]
ands w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp19
b .Ltmp18
.Ltmp18:
ldr x8, [sp, #8]
ldur w0, [x29, #-4]
ldr x9, [sp, #24]
ldrsw x10, [sp, #20]
ldr x1, [x9, x10, lsl #3]
blr x8
b .Ltmp20
.Ltmp19:
ldr x8, [sp, #8]
ldr x9, [sp, #24]
ldrsw x10, [sp, #20]
ldr x0, [x9, x10, lsl #3]
blr x8
b .Ltmp20
.Ltmp20:
b .Ltmp21
.Ltmp21:
ldr w8, [sp, #4]
ldur x9, [x29, #-24]
ldr w9, [x9, #8]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp23
b .Ltmp22
.Ltmp22:
ldr x8, [sp, #32]
ldr x8, [x8]
ldur x9, [x29, #-24]
subs x8, x8, x9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp24
b .Ltmp23
.Ltmp23:
b .Ltmp1
.Ltmp24:
b .Ltmp25
.Ltmp25:
ldr w8, [sp, #20]
subs w8, w8, #0x1
str w8, [sp, #20]
b .Ltmp4
.Ltmp26:
b .Ltmp27
.Ltmp27:
ldp x29, x30, [sp, #64]
add sp, sp, #0x50
ret