; Start the panel word cycle. Set the task field only if allocation succeeds.
; COM_10.P +$7066

        org     $00ff7066

panel_cycle_entry          equ     $00ff707c
allocate_task              equ     $00ff3be8

start_panel_word_cycle_com10:
        lea.l     panel_cycle_entry.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_cycle
        rts

initialize_cycle:
        move.w    #$100,$22(a1)
        rts
