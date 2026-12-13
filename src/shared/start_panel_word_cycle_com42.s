; Start the record panel cycle. Set the task field only after allocation.
; COM_42.P +$789E

        org     $00ff789e

panel_cycle_entry          equ     $00ff78b4
allocate_task              equ     $00ff3608

start_panel_word_cycle_com42:
        lea.l     panel_cycle_entry.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.w    #$100,$22(a1)
        rts
