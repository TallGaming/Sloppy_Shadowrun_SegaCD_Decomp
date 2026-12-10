; Start a script record task.
; SRUN_X.P [0x2148,0x2162), called from the matched script-record handler.
; Pass the local descriptor to the existing task setup helper.
; On carry clear, link the new A1 record to A0 and set word +$22.
; The descriptor and helper remain separate; their effects and bounds
; are not established by this routine.

        org     $00ff2148

task_descriptor         equ     $00ff2162
existing_task_setup     equ     $00ff2396

srun_x_begin_script_task_2148:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .ready
        rts

.ready:
        move.l  a0,$30(a1)
        move.w  #$100,$22(a1)
        rts

srun_x_begin_script_task_2148_end:
        ifne    srun_x_begin_script_task_2148_end-srun_x_begin_script_task_2148-$1a
        fail    "task setup size changed"
        endif
