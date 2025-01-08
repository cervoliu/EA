__mcmp:
ldr w2, [x1, #20]
mov x5, x0
ldr w0, [x0, #20]
subs w0, w0, w2
b.ne .Ltmp2  // b.any
sbfiz x3, x2, #2, #32
add x5, x5, #0x18
add x1, x1, #0x18
add x2, x5, x3
add x1, x1, x3
b .Ltmp1
.Ltmp0:
cmp x5, x2
b.cs .Ltmp2  // b.hs, b.nlast
.Ltmp1:
ldr w4, [x2, #-4]!
ldr w3, [x1, #-4]!
cmp w4, w3
b.eq .Ltmp0  // b.none
mov w0, #0xffffffff // #-1
csinc w0, w0, wzr, cc // cc = lo, ul, last
.Ltmp2:
ret
nop
nop
nop