p23:
    mov     w1, 1431655765
    and     x1, x1, x0, asr 1
    sub     x1, x0, x1
    mov     w2, 858993459
    and     x0, x2, x1, asr 2
    and     x1, x1, x2
    add     x0, x0, x1
    add     x0, x0, x0, asr 4
    mov     w1, 0   ; add 1
    mov     w1, 252645135
    and     x0, x0, x1
    add     x0, x0, x0, asr 8
    add     x0, x0, x0, asr 16
    and     x0, x0, 63
    ret

; compiled by ARM64 gcc 13.2.0 with -O1 option
