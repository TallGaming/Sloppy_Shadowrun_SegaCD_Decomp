; Start the record phase task and duplicate the initial row pair across 256 rows.
; Actor table slot $06 at COM_68.P +$817E

        org     $00ff817e

phase_task              equ     $ff81d2
register_task           equ     $ff3e1c
row_pairs               equ     $ffc49c
scroll_flags            equ     $ffc3eb
stop_script             equ     $ffc415
script_wait             equ     $ffceb0

com_68_start_scene_phase_rows_817e:
        lea     phase_task.l,a1
        bsr.w   register_task
        bcc.b   .init
        rts
.init:
        move.w  #4,$38(a1)
        move.w  #2,$26(a1)
        move.w  #$800,$3a(a1)
        lea     row_pairs.l,a2
        move.w  #0,(a2)+
        move.w  (a2)+,d1
        move.w  #254,d4
        clr.w   d0
.copy:
        move.w  d0,(a2)+
        move.w  d1,(a2)+
        dbra    d4,.copy
        ori.b   #3,scroll_flags.l
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
