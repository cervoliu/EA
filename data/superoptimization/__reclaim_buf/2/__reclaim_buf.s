L0:
ldp x9, x8, [x1]
str xzr, [x1, 16]
strb wzr, [x1, 40]
str x8, [x9, 8]
ldr x8, [x1, 8]
str x9, [x8]
ldr x8, [x0, 600]
str x8, [x1]
ldr x9, [x8, 8]
ldr x8, [x0, 600]
str x9, [x1, 8]
str x1, [x8, 8]
ldr x8, [x1, 8]
str x1, [x8]
ret
neg x0, x0