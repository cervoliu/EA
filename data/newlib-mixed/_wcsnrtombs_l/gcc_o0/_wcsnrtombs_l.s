_wcsnrtombs_l:
stp x29, x30, [sp, #-144]!
mov x29, sp
str x0, [sp, #72]
str x1, [sp, #64]
str x2, [sp, #56]
str x3, [sp, #48]
str x4, [sp, #40]
str x5, [sp, #32]
str x6, [sp, #24]
ldr x0, [sp, #64]
str x0, [sp, #136]
ldr x0, [sp, #64]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0xffffffffffffffff // #-1
str x0, [sp, #40]
.Ltmp0:
str xzr, [sp, #120]
ldr x0, [sp, #56]
ldr x0, [x0]
str x0, [sp, #128]
b .Ltmp8
.Ltmp1:
ldr x0, [sp, #32]
ldr w0, [x0]
str w0, [sp, #112]
ldr x0, [sp, #32]
ldr w0, [x0, #4]
str w0, [sp, #108]
ldr x0, [sp, #24]
ldr x4, [x0, #224]
ldr x0, [sp, #128]
ldr w1, [x0]
add x0, sp, #0x58
ldr x3, [sp, #32]
mov w2, w1
mov x1, x0
ldr x0, [sp, #72]
blr x4
str w0, [sp, #104]
ldr w0, [sp, #104]
cmn w0, #0x1
b.ne .Ltmp2  // b.any
ldr x0, [sp, #72]
mov w1, #0x8a // #138
str w1, [x0]
ldr x0, [sp, #32]
str wzr, [x0]
mov x0, #0xffffffffffffffff // #-1
b .Ltmp10
.Ltmp2:
ldrsw x1, [sp, #104]
ldr x0, [sp, #120]
add x0, x1, x0
ldr x1, [sp, #40]
cmp x1, x0
b.cc .Ltmp7  // b.lo, b.ul, b.last
ldrsw x0, [sp, #104]
ldr x1, [sp, #120]
add x0, x1, x0
str x0, [sp, #120]
ldr x0, [sp, #64]
cmp x0, #0x0
b.eq .Ltmp5  // b.none
str wzr, [sp, #116]
b .Ltmp4
.Ltmp3:
ldr x0, [sp, #136]
add x1, x0, #0x1
str x1, [sp, #136]
ldrsw x1, [sp, #116]
add x2, sp, #0x58
ldrb w1, [x2, x1]
strb w1, [x0]
ldr w0, [sp, #116]
add w0, w0, #0x1
str w0, [sp, #116]
.Ltmp4:
ldr w1, [sp, #116]
ldr w0, [sp, #104]
cmp w1, w0
b.lt .Ltmp3  // b.tstop
ldr x0, [sp, #56]
ldr x0, [x0]
add x1, x0, #0x4
ldr x0, [sp, #56]
str x1, [x0]
.Ltmp5:
ldr x0, [sp, #128]
add x1, x0, #0x4
str x1, [sp, #128]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp8  // b.any
ldr x0, [sp, #64]
cmp x0, #0x0
b.eq .Ltmp6  // b.none
ldr x0, [sp, #56]
str xzr, [x0]
.Ltmp6:
ldr x0, [sp, #32]
str wzr, [x0]
ldr x0, [sp, #120]
sub x0, x0, #0x1
b .Ltmp10
.Ltmp7:
ldr x0, [sp, #32]
ldr w1, [sp, #112]
str w1, [x0]
ldr x0, [sp, #32]
ldr w1, [sp, #108]
str w1, [x0, #4]
str xzr, [sp, #40]
.Ltmp8:
ldr x1, [sp, #120]
ldr x0, [sp, #40]
cmp x1, x0
b.cs .Ltmp9  // b.hs, b.nlast
ldr x0, [sp, #48]
sub x1, x0, #0x1
str x1, [sp, #48]
cmp x0, #0x0
b.ne .Ltmp1  // b.any
.Ltmp9:
ldr x0, [sp, #120]
.Ltmp10:
ldp x29, x30, [sp], #144
ret