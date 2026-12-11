; Update a periodic action record.
; COM_32.P [0xA53A,0xA558); the matched setup initializes this timer.
; The value and continuation helpers remain outside this unit.

        org     $00ffa53a

choose_action_value     equ $00ff3296
continue_record_task    equ $00ff3e10

com_32_process_periodic_action_task_a53a:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        move.b  #8,$22(a0)
        move.w  #5,d0
        bsr.w   choose_action_value
        move.b  d0,$9(a0)
        bra.w   continue_record_task
