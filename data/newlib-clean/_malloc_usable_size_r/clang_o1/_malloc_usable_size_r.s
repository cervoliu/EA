_malloc_usable_size_r:
cbz x1, .Ltmp0
ldur x8, [x1, #-8]
tbnz w8, #1, .Ltmp1
and x9, x8, #0xfffffffffffffffe
add x9, x1, x9
ldurb w9, [x9, #-8]
tbnz w9, #0, .Ltmp2
.Ltmp0:
mov x0, xzr
ret
.Ltmp1:
sub x8, x8, #0x10
and x0, x8, #0xfffffffffffffffc
ret
.Ltmp2:
sub x8, x8, #0x8
and x0, x8, #0xfffffffffffffffc
ret