; Link the blinking prompt to the parent dialogue and set its position and scale.
; SRUN_A.P +$0D30.

        org     $00ff0d30

prompt_callback            equ     $00ff0d62
allocate_task              equ     $00ff314e

srun_a_start_dialogue_prompt_0d30:
        lea.l     prompt_callback.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_prompt
        rts

initialize_prompt:
        move.l    a0,$30(a1)
        move.b    #$ff,$2d(a0)
        move.w    #$1a8,$a(a1)
        move.w    #$150,$e(a1)
        move.w    #$b,$8(a1)
        move.w    #$100,$22(a1)
        rts
