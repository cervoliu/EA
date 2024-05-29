


main:
    mov x0, 0x1000    
    mov x1, 8        
    mov x2, x0        
    mov x3, x1        
    mov x4, 0xc8      
    mov x5, 0         

set_loop:
    cmp x3, 0         
    beq sum_loop      
    strb w4, [x2], 1  
    sub x3, x3, 1     
    b set_loop        

sum_loop:
    cmp x1, 0         
    beq end           
    ldrb w6, [x0], 1  
    add x5, x5, x6    
    sub x1, x1, 1     
    b sum_loop        

end:
    mov x0, x5        
    ret               