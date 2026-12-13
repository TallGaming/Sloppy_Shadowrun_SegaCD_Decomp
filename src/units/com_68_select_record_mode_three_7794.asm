; Copy the first task value and select record mode three.
; COM_68.P +$7794

        org     $00ff7794

record_task_value          equ     $00ffced8

com_68_select_record_mode_three_7794:
        move.w    $48(a0),record_task_value.l
        move.w    #$8,$28(a0)
        move.w    #$3,$2a(a0)
        rts
