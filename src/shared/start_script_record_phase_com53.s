; Start the scene phase and repeat the second word of the initial pair.
; COM_53.P +$7FDA. Indexed pointer at +$8C80.

        org     $00ff7fda

task_callback              equ     $00ff802e
allocate_task              equ     $00ff3608
phase_pairs                equ     $00ffba9c
display_flags              equ     $00ffb9eb
stop_fetch                 equ     $00ffba15
phase_active               equ     $00ffc6ea

start_script_record_phase_com53:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.w    #$4,$38(a1)
        move.w    #$2,$26(a1)
        move.w    #$800,$3a(a1)
        ; Keep the first pair as the template for the other 255 entries.
        lea.l     phase_pairs.l,a2
        move.w    #$0,(a2)+
        move.w    (a2)+,d1
        move.w    #$fe,d4
        clr.w     d0

repeat_pair:
        move.w    d0,(a2)+
        move.w    d1,(a2)+
        dbra      d4,repeat_pair
        ori.b     #$3,display_flags.l
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,phase_active.l
        rts
