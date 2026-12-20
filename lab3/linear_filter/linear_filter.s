.data
.org 0x88
input_addr:  .word 0x80
output_addr: .word 0x84

.text
_start:
    addi s10, zero, %lo(input_addr) / addi s11, zero, %lo(output_addr) /               /
    addi s1, zero, 3                / mv t1, zero                      / lw s10, 0(s10) /
    mv t2, zero                     /                                  / lw s11, 0(s11) /
                                    /                                  / lw s2, 0(s10)  / beqz s2, done
filter:
    add t3, t1, t1   / addi s2, s2, -1 / lw t0, 0(s10) /
    mul t4, t0, s1   / add t3, t3, t2  /               /
    add t5, t4, t3   / mv t2, t1       /               /
    mv t1, t0        /                 / sw t5, 0(s11) / bnez s2, filter

done:
                     /                 /               / halt
