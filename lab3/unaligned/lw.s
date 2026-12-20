.data
.org 0x100
sample: .word 0x44332211
second: .word 0x88776655

.text
_start:
    addi t0, zero, %lo(sample)
    lw   a0, 0(t0)  ; контроль, адрес 0x100
    lw   a1, 1(t0)  ; 0x101
    lw   a2, 2(t0)  ; 0x102
    lw   a3, 3(t0)  ; 0x103
    halt
