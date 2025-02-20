__fpending:
ldr x1, [x0]
ldr x0, [x0, #24]
sub x0, x1, x0
ret
nop
nop