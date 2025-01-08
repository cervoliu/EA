__mcmp:
mov x5, x0
ldr w0, [x0, #20]
ldr w2, [x1, #20]
subs w0, w0, w2
b.ne .Ltmp2  // b.any
add x5, x5, #0x18
sbfiz x3, x2, #2, #32
add x2, x5, x3
add x1, x1, #0x18
add x1, x1, x3
.Ltmp0:
ldr w4, [x2, #-4]!
ldr w3, [x1, #-4]!
cmp w4, w3
b.ne .Ltmp1  // b.any
cmp x5, x2
b.cc .Ltmp0  // b.lo, b.ul, b.last
b .Ltmp2
.Ltmp1:
mov w0, #0xffffffff // #-1
cneg w0, w0, cs // cs = hs, nlast
.Ltmp2:
ret
