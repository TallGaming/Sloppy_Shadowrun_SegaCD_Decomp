; Set a record's direction and frame index from the selected scene record.
; Save its previous callback and install the existing continuation at +$9462.

        org     $00ff9422

selected_scene_record   equ $0021abde
saved_record_callback   equ $0021ac12
existing_direction      equ $00ff3f42
existing_record_refresh equ $00ff3efa
record_continuation     equ $00ff9462

set_record_direction_callback:
        movea.l selected_scene_record.l,a1
        bsr.w   existing_direction
        lsr.w   #1,d0
        move.b  d0,$41(a0)
        clr.b   d1
        move.b  $32(a0),d1
        mulu.w  d1,d0
        add.b   $33(a0),d0
        move.b  d0,$31(a0)
        move.b  d0,$9(a0)
        move.w  #$100,$22(a0)
        move.l  $34(a0),saved_record_callback.l
        move.l  #record_continuation,$34(a0)
        bsr.w   existing_record_refresh
        rts
