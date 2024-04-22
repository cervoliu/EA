loop:
    subs x0, x0, #1    ; X0 = X0 - 1，并更新条件标志
    b.ne loop          ; 如果结果不为零，则跳回 loop

; 应该可以被优化为 mov x0, #0
