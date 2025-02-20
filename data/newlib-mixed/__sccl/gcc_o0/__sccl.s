__sccl:
stp x19, x20, [sp, #-32]!
str x21, [sp, #16]
mov x2, x0
mov x0, x1
mov x1, x0
add x0, x1, #0x1
ldrb w1, [x1]
mov w20, w1
cmp w20, #0x5e
b.ne .Ltmp0  // b.any
mov w21, #0x1 // #1
mov x1, x0
add x0, x1, #0x1
ldrb w1, [x1]
mov w20, w1
b .Ltmp1
.Ltmp0:
mov w21, #0x0 // #0
.Ltmp1:
mov w19, #0x0 // #0
b .Ltmp3
.Ltmp2:
sxtw x1, w19
add x1, x2, x1
and w3, w21, #0xff
strb w3, [x1]
add w19, w19, #0x1
.Ltmp3:
cmp w19, #0xff
b.le .Ltmp2
cmp w20, #0x0
b.ne .Ltmp4  // b.any
sub x0, x0, #0x1
b .Ltmp14
.Ltmp4:
mov w1, #0x1 // #1
sub w21, w1, w21
.Ltmp5:
sxtw x1, w20
add x1, x2, x1
and w3, w21, #0xff
strb w3, [x1]
.Ltmp6:
mov x1, x0
add x0, x1, #0x1
ldrb w1, [x1]
mov w19, w1
cmp w19, #0x5d
b.eq .Ltmp14  // b.none
cmp w19, #0x5d
b.gt .Ltmp12
cmp w19, #0x0
b.eq .Ltmp7  // b.none
cmp w19, #0x2d
b.eq .Ltmp8  // b.none
b .Ltmp12
.Ltmp7:
sub x0, x0, #0x1
b .Ltmp14
.Ltmp8:
ldrb w1, [x0]
mov w19, w1
cmp w19, #0x5d
b.eq .Ltmp9  // b.none
cmp w19, w20
b.ge .Ltmp10  // b.tcont
.Ltmp9:
mov w20, #0x2d // #45
b .Ltmp13
.Ltmp10:
add x0, x0, #0x1
.Ltmp11:
add w20, w20, #0x1
sxtw x1, w20
add x1, x2, x1
and w3, w21, #0xff
strb w3, [x1]
cmp w20, w19
b.lt .Ltmp11  // b.tstop
b .Ltmp6
.Ltmp12:
mov w20, w19
nop
.Ltmp13:
b .Ltmp5
.Ltmp14:
ldr x21, [sp, #16]
ldp x19, x20, [sp], #32
ret