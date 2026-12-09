; Update a scene record from its history slot.
; COM_42.P [0x834C,0x83B8); 108 bytes in 3 overlays.
; Derive a 64-slot index from the record pool position and the history
; index at $FFC570. Read coordinates from $FFC572 and a byte from
; the parallel list at $FFC672. If coordinates changed, update record
; fields, call two existing helpers and store the returned grid X/Y.
; The caller initializes scene-record fields. Bounds remain unproven.

        org     $00ff834c

history_index                  equ     $00ffc570
history_coordinates            equ     $00ffc572
history_values                 equ     $00ffc672
advance_record_animation       equ     $00ff389a
calculate_record_grid_coordinates equ     $00ff868e

update_record_from_scene_history:
        ; Select the record history slot and read its coordinates.
        move.l    a0,d0
        subi.l    #$ffc800,d0
        lsr.w     #$7,d0
        subq.w    #$1,d0
        mulu.w    #$c,d0
        add.w     history_index.l,d0
        andi.w    #$3f,d0
        move.w    d0,d1
        lsl.w     #$2,d0
        lea.l     history_coordinates.l,a1
        lea.l     history_values.l,a2
        move.w    (a1,d0.w),d2
        move.w    $2(a1,d0.w),d3
        cmp.w     $a(a0),d2
        bne.b     update_record_from_scene_history_update_record
        cmp.w     $e(a0),d3
        beq.b     update_record_from_scene_history_return
update_record_from_scene_history_update_record:
        ; Update the record only when the coordinates differ.
        move.w    d2,$a(a0)
        move.w    d3,$e(a0)
        move.b    (a2,d1.w),d0
        move.b    d0,$30(a0)
        lsr.b     #$2,d0
        move.b    d0,d1
        lsl.b     #$1,d0
        add.b     d1,d0
        move.b    d0,$31(a0)
        ; Advance record state and publish the returned grid coordinates.
        bsr.w     advance_record_animation
        bsr.w     calculate_record_grid_coordinates
        move.b    d0,$75(a0)
        move.b    d1,$76(a0)
update_record_from_scene_history_return:
        rts

update_record_from_scene_history_end:
        ifne    update_record_from_scene_history_end-update_record_from_scene_history-$6c
        fail    "update_record_from_scene_history size changed"
        endif
