; Prepare COM_42 scene-record display entries.
; COM_42.P [0x44EE,0x45D8); 234 bytes in 6 game images.
; Use record fields, scene coordinates and overlay tables to prepare
; display entries. The scene-record scan calls this routine. Record,
; table and output bounds remain unproven.

        org     $00ff44ee

scene_table_4c                 equ     $00ffba4c
scene_table_4e                 equ     $00ffba4e
scene_table_9c                 equ     $00ffba9c
scene_table_9e                 equ     $00ffba9e
scene_cell_y                   equ     $00ffc3f2
scene_entry_flag               equ     $00ffc714
scene_entry_state              equ     $00ffc716

prepare_scene_record_entries_com42:
        ; Check the scene-record inputs.
        move.w    scene_table_9c.l,d5
        move.w    scene_table_4c.l,d6
        btst.b    #$6,$6(a0)
        bne.b     prepare_scene_record_entries_com42_prepare_record_data
        move.w    scene_table_9e.l,d5
        move.w    scene_table_4e.l,d6
        btst.b    #$5,$6(a0)
        bne.b     prepare_scene_record_entries_com42_prepare_record_data
        moveq     #$0,d5
        moveq     #$0,d6
prepare_scene_record_entries_com42_prepare_record_data:
        ; Prepare the record data and tables.
        clr.w     scene_entry_flag.l
        clr.w     scene_entry_state.l
        moveq     #$0,d0
        move.b    $8(a0),d0
        lsl.w     #$2,d0
        movea.l   (a2,d0.w),a5
        moveq     #$0,d0
        move.b    $9(a0),d0
        lsl.w     #$2,d0
        movea.l   (a5,d0.w),a3
        move.w    (a3)+,d0
        cmpi.w    #$ffff,d0
        bne.b     prepare_scene_record_entries_com42_next_part
        rts
prepare_scene_record_entries_com42_next_part:
        ; Read the next record part.
        move.w    (a3)+,d1
        add.w     $a(a0),d1
        add.w     d5,d1
        cmpi.w    #$200,d1
        bcs.b     prepare_scene_record_entries_com42_adjust_first_value
        cmpi.w    #$fe20,d1
        bcs.w     prepare_scene_record_entries_com42_advance_part
prepare_scene_record_entries_com42_adjust_first_value:
        swap      d1
        move.w    (a3)+,d1
        add.w     $e(a0),d1
        sub.w     d6,d1
        bmi.b     prepare_scene_record_entries_com42_read_second_value
        cmpi.w    #$200,d1
        bcs.b     prepare_scene_record_entries_com42_read_second_value
        cmpi.w    #$fe20,d1
        bcs.w     prepare_scene_record_entries_com42_advance_part
prepare_scene_record_entries_com42_read_second_value:
        move.w    (a3)+,d2
        move.w    (a3)+,d3
        btst.b    #$4,$6(a0)
        beq.b     prepare_scene_record_entries_com42_test_record_flags
        move.w    $2e(a0),d4
        andi.w    #$e000,d4
        andi.w    #$1fff,d3
        or.w      d4,d3
prepare_scene_record_entries_com42_test_record_flags:
        ; Test the record flags.
        btst.b    #$6,$7(a0)
        beq.b     prepare_scene_record_entries_com42_prepare_output
        clr.w     d4
        move.b    $76(a0),d4
        sub.w     scene_cell_y.l,d4
        subi.w    #$d,d4
        neg.w     d4
        bra.b     prepare_scene_record_entries_com42_write_output
prepare_scene_record_entries_com42_prepare_output:
        move.w    d2,d4
        andi.w    #$ff,d4
        andi.w    #$ff00,d2
prepare_scene_record_entries_com42_write_output:
        ; Write the prepared display entry.
        move.w    d1,(a1)+
        move.w    d2,(a1)+
        move.w    d3,(a1)+
        swap      d1
        move.w    d1,(a1)+
        move.b    d4,(a4)+
        addq.w    #$1,scene_entry_flag.l
        addq.w    #$1,d7
        cmpi.w    #$50,d7
        bcc.b     prepare_scene_record_entries_com42_return_from_record
prepare_scene_record_entries_com42_advance_part:
        ; Continue with the next part.
        dbra      d0,prepare_scene_record_entries_com42_next_part
prepare_scene_record_entries_com42_return_from_record:
        rts

prepare_scene_record_entries_com42_end:
        ifne    prepare_scene_record_entries_com42_end-prepare_scene_record_entries_com42-$ea
        fail    "prepare_scene_record_entries_com42 size changed"
        endif
