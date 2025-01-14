stpncpy:
sub sp, sp, #0x40
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str xzr, [sp, #56]
ldr x1, [sp, #16]
ldr x0, [sp, #24]
orr x0, x1, x0
and x0, x0, #0x7
cmp x0, #0x0
b.ne .Ltmp4  // b.any
ldr x0, [sp, #8]
cmp x0, #0x7
b.ls .Ltmp4  // b.plast
ldr x0, [sp, #24]
str x0, [sp, #48]
ldr x0, [sp, #16]
str x0, [sp, #40]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
sub x0, x0, #0x8
str x0, [sp, #8]
ldr x1, [sp, #40]
add x0, x1, #0x8
str x0, [sp, #40]
ldr x0, [sp, #48]
add x2, x0, #0x8
str x2, [sp, #48]
ldr x1, [x1]
str x1, [x0]
.Ltmp1:
ldr x0, [sp, #8]
cmp x0, #0x7
b.ls .Ltmp2  // b.plast
ldr x0, [sp, #40]
ldr x1, [x0]
mov x0, #0xfefefefefefefefe // #-72340172838076674
movk x0, #0xfeff
add x1, x1, x0
ldr x0, [sp, #40]
ldr x0, [x0]
mvn x0, x0
and x0, x1, x0
and x0, x0, #0x8080808080808080
cmp x0, #0x0
b.eq .Ltmp0  // b.none
.Ltmp2:
ldr x0, [sp, #48]
str x0, [sp, #24]
ldr x0, [sp, #40]
str x0, [sp, #16]
b .Ltmp4
.Ltmp3:
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
ldr x1, [sp, #16]
add x0, x1, #0x1
str x0, [sp, #16]
ldr x0, [sp, #24]
add x2, x0, #0x1
str x2, [sp, #24]
ldrb w1, [x1]
strb w1, [x0]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp4  // b.any
ldr x0, [sp, #24]
sub x0, x0, #0x1
str x0, [sp, #56]
b .Ltmp5
.Ltmp4:
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp3  // b.any
.Ltmp5:
b .Ltmp7
.Ltmp6:
ldr x0, [sp, #24]
add x1, x0, #0x1
str x1, [sp, #24]
strb wzr, [x0]
.Ltmp7:
ldr x0, [sp, #8]
sub x1, x0, #0x1
str x1, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp6  // b.any
ldr x0, [sp, #56]
cmp x0, #0x0
b.eq .Ltmp8  // b.none
ldr x0, [sp, #56]
b .Ltmp9
.Ltmp8:
ldr x0, [sp, #24]
.Ltmp9:
add sp, sp, #0x40
ret