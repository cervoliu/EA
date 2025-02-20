memccpy:
sub sp, sp, #0x70
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
str x3, [sp]
str xzr, [sp, #104]
ldr x0, [sp, #24]
str x0, [sp, #96]
ldr x0, [sp, #16]
str x0, [sp, #88]
ldr w0, [sp, #12]
strb w0, [sp, #55]
ldr x0, [sp]
cmp x0, #0x7
b.ls .Ltmp7  // b.plast
ldr x1, [sp, #88]
ldr x0, [sp, #96]
orr x0, x1, x0
and x0, x0, #0x7
cmp x0, #0x0
b.ne .Ltmp7  // b.any
str xzr, [sp, #56]
ldr x0, [sp, #96]
str x0, [sp, #80]
ldr x0, [sp, #88]
str x0, [sp, #72]
str wzr, [sp, #68]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #56]
lsl x1, x0, #8
ldrb w0, [sp, #55]
add x0, x1, x0
str x0, [sp, #56]
ldr w0, [sp, #68]
add w0, w0, #0x1
str w0, [sp, #68]
.Ltmp1:
ldr w0, [sp, #68]
cmp w0, #0x7
b.ls .Ltmp0  // b.plast
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #72]
ldr x0, [x0]
str x0, [sp, #40]
ldr x1, [sp, #40]
ldr x0, [sp, #56]
eor x0, x1, x0
str x0, [sp, #40]
ldr x1, [sp, #40]
mov x0, #0xfefefefefefefefe // #-72340172838076674
movk x0, #0xfeff
add x1, x1, x0
ldr x0, [sp, #40]
mvn x0, x0
and x0, x1, x0
and x0, x0, #0x8080808080808080
cmp x0, #0x0
b.ne .Ltmp4  // b.any
ldr x1, [sp, #72]
add x0, x1, #0x8
str x0, [sp, #72]
ldr x0, [sp, #80]
add x2, x0, #0x8
str x2, [sp, #80]
ldr x1, [x1]
str x1, [x0]
ldr x0, [sp]
sub x0, x0, #0x8
str x0, [sp]
.Ltmp3:
ldr x0, [sp]
cmp x0, #0x7
b.hi .Ltmp2  // b.pmore
b .Ltmp5
.Ltmp4:
nop
.Ltmp5:
ldr x0, [sp, #80]
str x0, [sp, #96]
ldr x0, [sp, #72]
str x0, [sp, #88]
b .Ltmp7
.Ltmp6:
ldr x1, [sp, #88]
add x0, x1, #0x1
str x0, [sp, #88]
ldr x0, [sp, #96]
add x2, x0, #0x1
str x2, [sp, #96]
ldrb w1, [x1]
strb w1, [x0]
ldrb w0, [x0]
ldrb w1, [sp, #55]
cmp w1, w0
b.ne .Ltmp7  // b.any
ldr x0, [sp, #96]
str x0, [sp, #104]
b .Ltmp8
.Ltmp7:
ldr x0, [sp]
sub x1, x0, #0x1
str x1, [sp]
cmp x0, #0x0
b.ne .Ltmp6  // b.any
.Ltmp8:
ldr x0, [sp, #104]
add sp, sp, #0x70
ret