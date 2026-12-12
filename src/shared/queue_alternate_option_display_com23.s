; Queue the alternate option display and continue in the matched selection handler.
; COM_23.P +$8518, COM_24.P +$8518

        org     $00ff8518

queue_panel_command     equ     $00ff36da
continue_selection      equ     $00ff8684

queue_alternate_option_display_com23:
        move.w  #$8001,d0
        bsr.w   queue_panel_command
        bra.w   continue_selection
