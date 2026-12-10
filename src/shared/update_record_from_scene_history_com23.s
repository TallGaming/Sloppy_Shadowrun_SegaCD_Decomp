; Update a scene record from its history slot in COM_23 and COM_24.
; Each [0x7EFA,0x7F66) body has mapped callers at +0x7EE0 and +0x7EF4.
; This is the matched scene-history path with different history bases and
; a one-bit state shift. Helpers and history bounds remain unproven.

        org     $00ff7efa

history_index                  equ     $00ffc470
history_coordinates            equ     $00ffc472
history_values                 equ     $00ffc572
advance_record_animation       equ     $00ff32f8
calculate_record_grid_coordinates equ     $00ff81be

update_record_from_scene_history_com23:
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
        bne.b     update_record_from_scene_history_com23_update_record
        cmp.w     $e(a0),d3
        beq.b     update_record_from_scene_history_com23_return
update_record_from_scene_history_com23_update_record:
        ; Update the record only when the coordinates differ.
        move.w    d2,$a(a0)
        move.w    d3,$e(a0)
        move.b    (a2,d1.w),d0
        move.b    d0,$30(a0)
        lsr.b     #$1,d0
        move.b    d0,d1
        lsl.b     #$1,d0
        add.b     d1,d0
        move.b    d0,$31(a0)
        ; Advance record state and publish the returned grid coordinates.
        bsr.w     advance_record_animation
        bsr.w     calculate_record_grid_coordinates
        move.b    d0,$75(a0)
        move.b    d1,$76(a0)
update_record_from_scene_history_com23_return:
        rts

update_record_from_scene_history_com23_end:
        ifne    update_record_from_scene_history_com23_end-update_record_from_scene_history_com23-$6c
        fail    "update_record_from_scene_history_com23 size changed"
        endif
