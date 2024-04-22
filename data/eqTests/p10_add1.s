p10:
    eor     x2, x0, x1
    and     x0, x0, x1
    cmp     x2, x0
    cset    x0, ls
    eor     x2, x2, 1
    eor     x2, x2, 1
    ; and     x2, x2, x2
    ; and     x0, x0, x0
    ret

; compiled by ARM64 gcc 13.2.0 with -O1 option