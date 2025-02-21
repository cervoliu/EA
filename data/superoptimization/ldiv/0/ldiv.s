ldiv:
mov x9, x0
sdiv x0, x0, x1
mov x8, x1
msub x1, x0, x1, x9
tbnz x9, #63, .Ltmp0
tbz x1, #63, .Ltmp0
add x0, x0, #0x1
sub x1, x1, x8
ret
.Ltmp0:
tbz x9, #63, .Ltmp1
sub x9, x0, #0x1
add x8, x1, x8
cmp x1, #0x1
csel x0, x0, x9, lt // lt = tstop
csel x1, x1, x8, lt // lt = tstop
.Ltmp1:
ret
