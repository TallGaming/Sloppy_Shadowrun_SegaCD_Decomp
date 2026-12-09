; Update scene-record values for COM_42 through COM_44.
; COM_42.P [0x4EA0,0x4F0E); 110 bytes in 3 overlays.
; Scan the 48-record pool at $FFC800 with an $80-byte stride. For
; records with flag bit 6 set and bit 5 clear, combine helper values and
; record bytes +$48/+$49, clamp a negative result to zero, and store it
; at +$77/+$78. Publish the greatest byte at $FFC4B2. The matched
; record-selection path uses this pool and value. Bounds are unproven.

        org     $00ff4ea0

selected_record_key            equ     $00ffc4b2
scene_record_pool              equ     $00ffc800
query_record_value_a           equ     $00ff9a5e
prepare_record_value_a         equ     $00ff6320
prepare_record_value_b         equ     $00ff6344
query_record_value_b           equ     $00ff9a4e
query_record_value_c           equ     $00ff9a14

update_scene_record_values_com42:
        ; Initialize the maximum and scan the scene-record pool.
        movem.l   a0,-(a7)
        clr.b     selected_record_key.l
        lea.l     scene_record_pool.l,a0
        move.w    #$2f,d7
update_scene_record_values_com42_next_record:
        ; Skip inactive records and calculate the record value.
        btst.b    #$6,$7(a0)
        beq.b     update_scene_record_values_com42_advance_record
        btst.b    #$5,$7(a0)
        bne.b     update_scene_record_values_com42_advance_record
        bsr.w     query_record_value_a
        add.b     $49(a0),d1
        bsr.w     prepare_record_value_a
        bsr.w     prepare_record_value_b
        add.b     $48(a0),d0
        bsr.w     query_record_value_b
        add.b     d1,d0
        bsr.w     query_record_value_c
        sub.b     d1,d0
        bpl.b     update_scene_record_values_com42_store_value
        clr.b     d0
update_scene_record_values_com42_store_value:
        ; Store the result and retain the maximum.
        move.b    d0,$77(a0)
        move.b    d0,$78(a0)
        cmp.b     selected_record_key.l,d0
        bcs.b     update_scene_record_values_com42_advance_record
        move.b    d0,selected_record_key.l
update_scene_record_values_com42_advance_record:
        ; Advance to the next record.
        adda.l    #$80,a0
        dbra      d7,update_scene_record_values_com42_next_record
        movem.l   (a7)+,a0
        rts

update_scene_record_values_com42_end:
        ifne    update_scene_record_values_com42_end-update_scene_record_values_com42-$6e
        fail    "update_scene_record_values_com42 size changed"
        endif
