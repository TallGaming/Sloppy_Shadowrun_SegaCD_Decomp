; Queue the first action option and continue in the matched selection handler.
; COM_23.P +$6342, COM_24.P +$6342

        org     $00ff6342

queue_panel_command     equ     $00ff36da
continue_selection      equ     $00ff64e6

queue_first_action_option_com23:
        move.w  #$8001,d0
        bsr.w   queue_panel_command
        bra.w   continue_selection
