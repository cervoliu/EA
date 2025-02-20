_malloc_usable_size_r:
cbz x1, .Ltmp2
ldur x2, [x1, #-8]
tbnz w2, #1, .Ltmp1
and x0, x2, #0xfffffffffffffffe
add x1, x1, x0
ldur x0, [x1, #-8]
and x2, x2, #0xfffffffffffffffc
sub x2, x2, #0x8
ands x0, x0, #0x1
csel x0, x2, x0, ne // ne = any
.Ltmp0:
ret
.Ltmp1:
and x2, x2, #0xfffffffffffffffc
sub x0, x2, #0x10
b .Ltmp0
.Ltmp2:
mov x0, #0x0 // #0
b .Ltmp0