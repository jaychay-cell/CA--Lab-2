li x20, 4 #x
li x21, 20 #a
li x22, 35 #b
li x23, 15 #c

li x5, 1
beq x20, x5, case1
li x5, 2
beq x20, x5, case2
li x5, 3
beq x20, x5, case3
li x5, 4
beq x20, x5, case4
beq x0, x0, default
case1:
    add x21, x22, x23 # a = b + c
    beq x0, x0, exit
case2:
    sub x21, x22, x23 # a = b - c
    beq x0, x0, exit
case3:
    slli x21, x22, 1 # a = b * 2
    beq x0, x0, exit
case4:
    srli x21, x22, 1 # a = b / 2
    beq x0, x0, exit
default:
    li x21, 0 # a = 0
    beq x0, x0, exit
exit:
    j exit