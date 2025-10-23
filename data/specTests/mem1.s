L0:
    ldrb w1, [x0]
    cmp w1, #1
    b.eq is_eq
    mov x2, #20
    b end
is_eq:
    mov x2, #10
end:
    str x2, [x0, #8]
    ret