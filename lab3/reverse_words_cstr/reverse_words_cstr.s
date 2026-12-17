.data
.org 0x88
input_addr:  .word 0x80
output_addr: .word 0x84
buffer: .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

.text
_start:
    .frame () $pos, $ch, $word, $printed, $input, $output
    locals.reserve 6
    i32.const input_addr i32.load local.set $input
    i32.const output_addr i32.load local.set $output
    i32.const buffer local.set $pos
    i32.const 0 local.set $printed

    i32.const 0
    i32.const buffer
    block
        loop
            local.get $input i32.load local.tee $ch i32.const 32 i32.eq
            if
                local.get $pos i32.const 1 i32.add
            else
                local.get $ch i32.const 10 i32.eq br_if 1
                local.get $pos local.get $ch i32.store8
            end

            local.get $input i32.load local.tee $ch i32.const 32 i32.eq
            if
                local.get $pos i32.const 2 i32.add
            else
                local.get $ch i32.const 10 i32.eq br_if 1
                local.get $pos local.get $ch i32.store8 1
            end

            local.get $input i32.load local.tee $ch i32.const 32 i32.eq
            if
                local.get $pos i32.const 3 i32.add
            else
                local.get $ch i32.const 10 i32.eq br_if 1
                local.get $pos local.get $ch i32.store8 2
            end

            local.get $pos i32.const 3 i32.add local.tee $pos
            i32.const buffer i32.const 63 i32.add i32.lt_u br_if 0
        end

        local.get $input i32.load i32.const 10 i32.eq br_if 0
        local.get $output i32.const 0xCCCCCCCC i32.store
        halt
    end

    block
        loop
            local.tee $word i32.eqz br_if 1
            local.get $word i32.load8_u local.tee $ch i32.eqz br_if 0
            local.get $printed
            if
                local.get $output i32.const 32 i32.store
            end
            i32.const 1 local.set $printed

            loop
                local.get $output local.get $ch i32.store
                local.get $word i32.const 1 i32.add local.tee $word
                i32.load8_u local.tee $ch br_if 0
            end
            br 0
        end
    end
    halt
