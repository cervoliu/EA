main:
        adr     x8, a
        adr     x9, b
        ldrb    w8, [x8, #5]
        strb    w8, [x9, #5]
        mov     w0, wzr
        ret

a:
        .ascii  "\000\001\002\003\004\005\006\007\b\t"

b:
        .ascii  "\001\002\003\004\005\006\007\b\t\n"