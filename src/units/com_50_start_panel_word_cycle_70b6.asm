; Start the panel word cycle. Set the task field only if allocation succeeds.
; COM_50.P +$70B6

        org     $00ff70b6

panel_cycle_entry          equ     $00ff70cc
allocate_task              equ     $00ff3c38

com_50_start_panel_word_cycle_70b6:
        lea.l     panel_cycle_entry.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_cycle
        rts

initialize_cycle:
        move.w    #$100,$22(a1)
        rts
