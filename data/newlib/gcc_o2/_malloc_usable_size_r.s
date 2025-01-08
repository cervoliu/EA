_malloc_usable_size_r:
cbz x1, .Ltmp1
ldur x0, [x1, #-8]
tbnz w0, #1, .Ltmp0
and x2, x0, #0xfffffffffffffffe
and x0, x0, #0xfffffffffffffffc
add x1, x1, x2
sub x2, x0, #0x8
ldur x0, [x1, #-8]
ands x0, x0, #0x1
csel x0, x2, x0, ne // ne = any
ret
.Ltmp0:
and x0, x0, #0xfffffffffffffffc
sub x0, x0, #0x10
ret
.Ltmp1:
mov x0, #0x0 // #0
ret