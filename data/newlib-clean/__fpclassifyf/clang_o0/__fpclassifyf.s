__fpclassifyf:
sub sp, sp, #0x10
str s0, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #8]
str w8, [sp]
ldr w8, [sp]
str w8, [sp, #4]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #4]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #4]
mov w9, #0x80000000 // #-2147483648
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
mov w8, #0x2 // #2
str w8, [sp, #12]
b .Ltmp18
.Ltmp4:
ldr w8, [sp, #4]
subs w8, w8, #0x800, lsl #12
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #4]
mov w9, #0x7f7fffff // #2139095039
subs w8, w8, w9
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp8
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #4]
mov w9, #0x80800000 // #-2139095040
subs w8, w8, w9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp9
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #4]
mov w9, #0xff7fffff // #-8388609
subs w8, w8, w9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
mov w8, #0x4 // #4
str w8, [sp, #12]
b .Ltmp18
.Ltmp9:
ldr w8, [sp, #4]
subs w8, w8, #0x1
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #4]
subs w8, w8, #0x800, lsl #12
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp13
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #4]
mov w9, #0x80000001 // #-2147483647
subs w8, w8, w9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp14
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #4]
mov w9, #0x807fffff // #-2139095041
subs w8, w8, w9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp14
b .Ltmp13
.Ltmp13:
mov w8, #0x3 // #3
str w8, [sp, #12]
b .Ltmp18
.Ltmp14:
ldr w8, [sp, #4]
mov w9, #0x7f800000 // #2139095040
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
ldr w8, [sp, #4]
adds w8, w8, #0x800, lsl #12
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
mov w8, #0x1 // #1
str w8, [sp, #12]
b .Ltmp18
.Ltmp17:
str wzr, [sp, #12]
b .Ltmp18
.Ltmp18:
ldr w0, [sp, #12]
add sp, sp, #0x10
ret