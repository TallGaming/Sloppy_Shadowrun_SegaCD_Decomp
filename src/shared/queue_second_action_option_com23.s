; Queue the second action option and continue in the matched selection handler.
; COM_23.P +$6416, COM_24.P +$6416

        org     $00ff6416

queue_panel_command     equ     $00ff36da
continue_selection      equ     $00ff6506

queue_second_action_option_com23:
        move.w  #$8002,d0
        bsr.w   queue_panel_command
        bra.w   continue_selection
