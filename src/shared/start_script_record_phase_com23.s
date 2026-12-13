; Initialize the scene phase and propagate the second word across 256 pairs.
; COM_23.P +$7BC4. Indexed pointer at +$881C.

        org     $00ff7bc4

task_callback              equ     $00ff7c18
allocate_task              equ     $00ff3064
phase_pairs                equ     $00ffb99c
display_flags              equ     $00ffb8eb
stop_fetch                 equ     $00ffb915
phase_active               equ     $00ffc5ea

start_script_record_phase_com23:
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
