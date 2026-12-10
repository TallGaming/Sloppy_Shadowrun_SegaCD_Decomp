; Initialize the COM_23 and COM_24 scene-record history.
; A0 points to the current record. Its direction selects a pair of deltas
; from the preserved table at +$80E0. The routine fills 64 coordinate and
; direction slots from the record's position. The maintained history reader
; consumes these arrays. Register, table-index and history bounds remain
; unproven. The sixteen-byte table is in the gap and is not written.

        org     $00ff80ca

history_direction_table equ     $00ff80e0
history_index           equ     $00ffc470
history_coordinates     equ     $00ffc472
history_values          equ     $00ffc572

initialize_scene_history_com23:
        clr.w   d0
        move.b  $30(a0),d0
        andi.w  #$00fc,d0
        move.w  history_direction_table(pc,d0.w),d3
        move.w  history_direction_table+2(pc,d0.w),d4
        bra.w   initialize_scene_history_com23_prepare

        ds.b    16              ; Reserve the preserved direction table.

initialize_scene_history_com23_prepare:
        clr.w   history_index.l
        lea.l   history_coordinates.l,a1
        lea.l   history_values.l,a2
        move.w  #$003f,d5
        move.w  $0a(a0),d0
        move.w  $0e(a0),d1
        move.b  $30(a0),d2

initialize_scene_history_com23_write_slot:
        move.w  d0,(a1)+
        move.w  d1,(a1)+
        move.b  d2,(a2)+
        add.w   d3,d0
        add.w   d4,d1
        dbra    d5,initialize_scene_history_com23_write_slot
        rts
