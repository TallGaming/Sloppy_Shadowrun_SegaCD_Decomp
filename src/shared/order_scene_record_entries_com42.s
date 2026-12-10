; Order COM_42 scene-record entries.
; COM_42.P [0x44A0,0x44E6); 70 bytes in 6 game images.
; Order the scene-scan byte entries and copy the selected values into
; the output records. The matched scene-record scan calls this routine.
; Record and output bounds remain unproven.

        org     $00ff44a0

scene_order_keys               equ     $00ffc068
scene_order_indices            equ     $00ffc0b8
scene_order_state              equ     $00ffc108
swap_scene_order_entries       equ     $00ff44e6

order_scene_record_entries_com42:
        ; Prepare the scene-record ordering.
        lea.l     scene_order_keys.l,a0
        lea.l     scene_order_indices.l,a1
        move.w    #$d,d0
        move.b    #$0,d2
order_scene_record_entries_com42_next_order_pass:
        move.w    d7,d3
        subq.w    #$1,d3
order_scene_record_entries_com42_compare_order_key:
        ; Compare the entry with the current order key.
        cmp.b     (a0,d3.w),d0
        bne.w     order_scene_record_entries_com42_advance_order_comparison
        bsr.w     swap_scene_order_entries
order_scene_record_entries_com42_advance_order_comparison:
        dbra      d3,order_scene_record_entries_com42_compare_order_key
        dbra      d0,order_scene_record_entries_com42_next_order_pass
        lea.l     scene_order_state.l,a0
        move.w    d7,d0
        subq.w    #$1,d0
order_scene_record_entries_com42_copy_ordered_entry:
        ; Copy the ordered entries.
        move.b    (a1)+,$3(a0)
        adda.l    #$8,a0
        dbra      d0,order_scene_record_entries_com42_copy_ordered_entry
        rts

order_scene_record_entries_com42_end:
        ifne    order_scene_record_entries_com42_end-order_scene_record_entries_com42-$46
        fail    "order_scene_record_entries_com42 size changed"
        endif
