; Start a callback continuation task.
; SRUN_A.P [0xAD2A,0xAD44), called from the matched callback continuation.
; Pass the local descriptor to the existing task setup helper.
; On carry clear, link the new A1 record to A0 and set byte +$2C.
; The descriptor and helper remain separate; their effects and bounds
; are not established by this routine.

        org     $00ffad2a

task_descriptor         equ     $00ffad44
existing_task_setup     equ     $00ff314e

srun_a_begin_callback_task_ad2a:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .ready
        rts

.ready:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        rts

srun_a_begin_callback_task_ad2a_end:
        ifne    srun_a_begin_callback_task_ad2a_end-srun_a_begin_callback_task_ad2a-$1a
        fail    "task setup size changed"
        endif
