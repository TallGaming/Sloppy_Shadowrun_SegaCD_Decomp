; Prepare action fields from the acting record table.
; COM_42.P [0x9DC6,0x9DFE); 56 bytes in 6 overlays.
; Record byte +$53 indexes 22-byte entries in the table at $FFC75E.
; Publish entry bytes +$12/+$13, set the field count to four and the
; scene search radius to one. The action dispatcher calls this routine.
; Record and table bounds remain unproven.

        org     $00ff9dc6

acting_record                  equ     $00ffc4ba
action_table                   equ     $00ffc75e
action_field_a                 equ     $00ffc737
action_field_b                 equ     $00ffc739
action_field_count             equ     $00ffc73a
scene_search_radius            equ     $00ffc478

prepare_record_action_table_fields:
        ; Select the action table entry from the acting record.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $53(a1),d0
        mulu.w    #$16,d0
        movea.l   action_table.l,a2
        ; Publish two entry bytes, the count and search radius.
        move.b    $12(a2,d0.w),action_field_a.l
        move.b    $13(a2,d0.w),action_field_b.l
        move.w    #$4,action_field_count.l
        move.w    #$1,scene_search_radius.l
        rts

prepare_record_action_table_fields_end:
        ifne    prepare_record_action_table_fields_end-prepare_record_action_table_fields-$38
        fail    "prepare_record_action_table_fields size changed"
        endif
