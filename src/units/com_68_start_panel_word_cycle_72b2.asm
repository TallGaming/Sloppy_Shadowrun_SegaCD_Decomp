; Start the panel word cycle. Set the task field only if allocation succeeds.
; COM_68.P +$72B2

        org     $00ff72b2

panel_cycle_entry          equ     $00ff72c8
allocate_task              equ     $00ff3e1c

com_68_start_panel_word_cycle_72b2:
        lea.l     panel_cycle_entry.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_cycle
        rts

initialize_cycle:
        move.w    #$100,$22(a1)
        rts
