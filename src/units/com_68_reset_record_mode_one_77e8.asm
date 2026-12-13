; Clear the record task value and select mode one.
; COM_68.P +$77E8

        org     $00ff77e8

record_task_value          equ     $00ffced8

com_68_reset_record_mode_one_77e8:
        clr.w     record_task_value.l
        move.w    #$4c,$28(a0)
        move.w    #$1,$2a(a0)
        rts
