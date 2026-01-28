li x22, 0 # i = 0 
li x23, 0 # sum = 0
li x10, 10 # loop end val 
li x5, 0x200 # base address

loop1:
    beq x22, x10, interval
    slli x6, x22, 2
    add x7, x5, x6
    sw x22, 0(x7)
    addi x22, x22, 1 
    beq x0, x0, loop1

interval: 
    li x22, 0 # i = 0

loop2:
    beq x22, x10, end
    slli x6, x22, 2
    add x7, x5, x6
    lw x17, 0(x7)
    add x23, x23, x17
    addi x22, x22, 1
    beq x0, x0, loop2

end:
    j end
