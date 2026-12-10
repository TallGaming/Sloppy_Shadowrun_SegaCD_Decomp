; Start a selected-record action task.
; COM_68.P [0x657A,0x6594), called from the matched selected-record action task.
; Pass the local descriptor to the existing task setup helper.
; On carry clear, link the new A1 record to A0 and set byte +$2C.
; The descriptor and helper remain separate; their effects and bounds
; are not established by this routine.

        org     $00ff657a

task_descriptor         equ     $00ff6594
existing_task_setup     equ     $00ff3e1c

com_68_begin_action_task_657a:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .ready
        rts

.ready:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        rts

com_68_begin_action_task_657a_end:
        ifne    com_68_begin_action_task_657a_end-com_68_begin_action_task_657a-$1a
        fail    "task setup size changed"
        endif
