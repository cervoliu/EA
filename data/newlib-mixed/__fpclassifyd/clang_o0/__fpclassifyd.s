__fpclassifyd:
sub sp, sp, #0x20
str d0, [sp, #16]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
str x8, [sp]
ldr w8, [sp, #4]
str w8, [sp, #12]
ldr w8, [sp]
str w8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #12]
mov w9, #0x80000000 // #-2147483648
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp6
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
mov w8, #0x2 // #2
str w8, [sp, #28]
b .Ltmp22
.Ltmp6:
ldr w8, [sp, #12]
subs w8, w8, #0x100, lsl #12
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #12]
mov w9, #0x7fefffff // #2146435071
subs w8, w8, w9
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp10
b .Ltmp8
.Ltmp8:
ldr w8, [sp, #12]
mov w9, #0x80100000 // #-2146435072
subs w8, w8, w9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp11
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #12]
mov w9, #0xffefffff // #-1048577
subs w8, w8, w9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
mov w8, #0x4 // #4
str w8, [sp, #28]
b .Ltmp22
.Ltmp11:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp13
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #12]
subs w8, w8, #0x100, lsl #12
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp15
b .Ltmp13
.Ltmp13:
ldr w8, [sp, #12]
mov w9, #0x80000000 // #-2147483648
subs w8, w8, w9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp16
b .Ltmp14
.Ltmp14:
ldr w8, [sp, #12]
mov w9, #0x800fffff // #-2146435073
subs w8, w8, w9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
mov w8, #0x3 // #3
str w8, [sp, #28]
b .Ltmp22
.Ltmp16:
ldr w8, [sp, #12]
mov w9, #0x7ff00000 // #2146435072
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp18
b .Ltmp17
.Ltmp17:
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp20
b .Ltmp18
.Ltmp18:
ldr w8, [sp, #12]
adds w8, w8, #0x100, lsl #12
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp21
b .Ltmp19
.Ltmp19:
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp21
b .Ltmp20
.Ltmp20:
mov w8, #0x1 // #1
str w8, [sp, #28]
b .Ltmp22
.Ltmp21:
str wzr, [sp, #28]
b .Ltmp22
.Ltmp22:
ldr w0, [sp, #28]
add sp, sp, #0x20
ret