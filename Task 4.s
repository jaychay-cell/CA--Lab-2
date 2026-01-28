li x5, 10 # a = 10
li x6, 10 # b = 10
li x7, 0  # i = 0
li x29, 0 # j = 0
li x10, 0x100 # array d base address

#byte array is assumed
outer:
    beq x7, x5, end
    inner:
        beq x29, x6, next
        slli x11, x29, 2
        add x11, x10, x11
        add x12, x7, x29 
        sb x12, 0(x11)
        addi x29, x29, 1
        beq x0, x0, inner
    next:
        addi x7, x7, 1
        li x29, 0
        beq x0, x0, outer
end:
    j end
