__fpending:
ldr x8, [x0]
ldr x9, [x0, #24]
sub x0, x8, x9
ret