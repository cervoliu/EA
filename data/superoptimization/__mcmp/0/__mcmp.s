__mcmp:
ldr w10, [x0, #20]
mov x8, x0
ldrsw x9, [x1, #20]
subs w0, w10, w9
b.eq .Ltmp0  // b.none
ret
.Ltmp0:
lsl x9, x9, #2
add x8, x8, #0x18
add x10, x9, x1
add x9, x8, x9
add x10, x10, #0x14
.Ltmp1:
ldr w11, [x9, #-4]!
ldr w12, [x10]
cmp w11, w12
b.ne .Ltmp2  // b.any
sub x10, x10, #0x4
cmp x9, x8
b.hi .Ltmp1  // b.pmore
mov w0, wzr
ret
.Ltmp2:
mov w8, #0xffffffff // #-1
cneg w0, w8, cs // cs = hs, nlast
ret