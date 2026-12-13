; Use the third task value for record mode two.
; COM_68.P +$77D2

        org     $00ff77d2

record_task_value          equ     $00ffced8

com_68_select_record_mode_two_77d2:
        move.w    $4c(a0),record_task_value.l
        move.w    #$3a,$28(a0)
        move.w    #$2,$2a(a0)
        rts
