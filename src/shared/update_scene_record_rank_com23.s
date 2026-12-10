; Update scene-record rank values for COM_23.
; COM_23.P [0x4A04,0x4A72); 110 bytes in 2 game images.
; Scan the scene-record pool, test each record flags byte, and update
; record byte +$78 and the shared maximum. Existing helpers calculate
; the record values. Record and helper bounds remain unproven.

        org     $00ff4a04

maximum_record_value           equ     $00ffc3b2
scene_record_pool              equ     $00ffc800
prepare_record_value           equ     $00ff8dce
test_record_grid_value         equ     $00ff5eae
test_second_grid_value         equ     $00ff5ed2
adjust_record_value            equ     $00ff8dbe
finish_record_value            equ     $00ff8d84

update_scene_record_rank_com23:
        ; Initialize the scene-record scan.
        movem.l   a0,-(a7)
        clr.b     maximum_record_value.l
        lea.l     scene_record_pool.l,a1
        move.w    #$2f,d7
update_scene_record_rank_com23_next_record:
        ; Test and update the next record.
        btst.b    #$6,$7(a1)
        beq.b     update_scene_record_rank_com23_advance_record
        btst.b    #$5,$7(a1)
        bne.b     update_scene_record_rank_com23_advance_record
        bsr.w     prepare_record_value
        add.b     $49(a1),d1
        bsr.w     test_record_grid_value
        bsr.w     test_second_grid_value
        add.b     $48(a1),d0
        bsr.w     adjust_record_value
        add.b     d1,d0
        bsr.w     finish_record_value
        sub.b     d1,d0
        bpl.b     update_scene_record_rank_com23_publish_record_value
        clr.b     d0
update_scene_record_rank_com23_publish_record_value:
        ; Publish the record value and update the maximum.
        move.b    d0,$77(a1)
        move.b    d0,$78(a1)
        cmp.b     maximum_record_value.l,d0
        bcs.b     update_scene_record_rank_com23_advance_record
        move.b    d0,maximum_record_value.l
update_scene_record_rank_com23_advance_record:
        adda.l    #$80,a1
        dbra      d7,update_scene_record_rank_com23_next_record
        movem.l   (a7)+,a0
        rts

update_scene_record_rank_com23_end:
        ifne    update_scene_record_rank_com23_end-update_scene_record_rank_com23-$6e
        fail    "update_scene_record_rank_com23 size changed"
        endif
