.data
.org 0x100
sample: .word 0x44332211
second: .word 0x88776655
value:  .word 0xAABBCCDD

.text
_start:
    addi t0, zero, %lo(sample)
    lw   t1, 8(t0)
    lw   t2, 0(t0)
    lw   t3, 4(t0)

    ; После каждой записи проверяем оба слова выровненными lw.
    sw   t1, 1(t0)
    lw   a0, 0(t0)
    lw   a1, 4(t0)

    ; Восстанавливаем исходные байты перед следующим опытом.
    sw   t2, 0(t0)
    sw   t3, 4(t0)
    sw   t1, 2(t0)
    lw   a2, 0(t0)
    lw   a3, 4(t0)

    sw   t2, 0(t0)
    sw   t3, 4(t0)
    sw   t1, 3(t0)
    lw   a4, 0(t0)
    lw   a5, 4(t0)
    halt
