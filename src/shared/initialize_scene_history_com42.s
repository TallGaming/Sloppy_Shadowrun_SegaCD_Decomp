; Initialize the COM_42-family scene-record position and direction history.
; A0 supplies the record. The preserved table in the 16-byte gap supplies
; direction deltas; 64 history slots are filled from the current position.

        org     $00ff854a

history_direction_table equ $00ff8560
history_index           equ $00ffc570
history_coordinates     equ $00ffc572
history_values          equ $00ffc672

initialize_scene_history_com42:
        clr.w   d0
        move.b  $30(a0),d0
        andi.w  #$fc,d0
        move.w  history_direction_table(pc,d0.w),d3
        move.w  history_direction_table+2(pc,d0.w),d4
        bra.w   initialize_scene_history_com42_prepare

        ds.b    16              ; Reserve the preserved direction table.

initialize_scene_history_com42_prepare:
        clr.w   history_index.l
        lea.l   history_coordinates.l,a1
        lea.l   history_values.l,a2
        move.w  #$3f,d5
        move.w  $a(a0),d0
        move.w  $e(a0),d1
        move.b  $30(a0),d2

initialize_scene_history_com42_write_slot:
        move.w  d0,(a1)+
        move.w  d1,(a1)+
        move.b  d2,(a2)+
        add.w   d3,d0
        add.w   d4,d1
        dbra    d5,initialize_scene_history_com42_write_slot
        rts
