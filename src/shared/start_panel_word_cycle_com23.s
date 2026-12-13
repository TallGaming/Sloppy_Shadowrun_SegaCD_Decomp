; Start the panel word cycle. Set the task field only if allocation succeeds.
; COM_23.P +$7488

        org     $00ff7488

panel_cycle_entry          equ     $00ff749e
allocate_task              equ     $00ff3064

start_panel_word_cycle_com23:
        lea.l     panel_cycle_entry.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_cycle
        rts

initialize_cycle:
        move.w    #$100,$22(a1)
        rts
