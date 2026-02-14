__trailz_D2A:
stp x29, x30, [sp, #-32]!
str x19, [sp, #16]
mov x29, sp
ldrsw x8, [x0, #20]
cmp w8, #0x1
b.lt .Ltmp1  // b.tstop
add x8, x0, x8, lsl #2
mov w19, wzr
add x8, x8, #0x18
add x9, x0, #0x18
.Ltmp0:
ldr w10, [x9]
cbnz w10, .Ltmp2
add w19, w19, #0x20
add x9, x9, #0x4
cmp x9, x8
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov w0, w19
ldr x19, [sp, #16]
ldp x29, x30, [sp], #32
ret
.Ltmp1:
mov w19, wzr
mov w0, w19
ldr x19, [sp, #16]
ldp x29, x30, [sp], #32
ret
.Ltmp2:
add x0, x29, #0x1c
str w10, [x29, #28]
bl __lo0bits
add w19, w0, w19
mov w0, w19
ldr x19, [sp, #16]
ldp x29, x30, [sp], #32
ret
__lo0bits:
ldr w8, [x0]
rbit w9, w8
clz w10, w9
lsr w9, w8, w10
str w9, [x0]
mov w0, w10
ret
