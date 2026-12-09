; Prepare indexed action fields for COM_53, COM_54 and COM_74.
; COM_53.P [0xA04E,0xA0AA); 92 bytes in 3 overlays.
; Use $FFC722 as an index into eight-byte entries at $FF99A2. Copy
; the eight entry bytes to the odd-addressed action fields $FFC725
; through $FFC733, then copy word $FFC726 to the scene search radius.
; The matched target-action calculation uses these fields. Table and
; index bounds remain unproven.

        org     $00ffa04e

action_entry_index             equ     $00ffc722
action_field_table             equ     $00ff99a2
action_field_0                 equ     $00ffc725
action_field_1                 equ     $00ffc727
action_field_2                 equ     $00ffc729
action_field_3                 equ     $00ffc72b
action_field_4                 equ     $00ffc72d
action_field_5                 equ     $00ffc72f
action_field_6                 equ     $00ffc731
action_field_7                 equ     $00ffc733
scene_radius_source            equ     $00ffc726
scene_search_radius            equ     $00ffc478

prepare_indexed_action_fields_com53:
        ; Select the indexed action field table entry.
        move.w    action_entry_index.l,d0
        lsl.w     #$3,d0
        lea.l     action_field_table.l,a2
        ; Publish its eight bytes to the action state.
        move.b    (a2,d0.w),action_field_0.l
        move.b    $1(a2,d0.w),action_field_1.l
        move.b    $2(a2,d0.w),action_field_2.l
        move.b    $3(a2,d0.w),action_field_3.l
        move.b    $4(a2,d0.w),action_field_4.l
        move.b    $5(a2,d0.w),action_field_5.l
        move.b    $6(a2,d0.w),action_field_6.l
        move.b    $7(a2,d0.w),action_field_7.l
        ; Copy the selected word to the scene search radius.
        move.w    scene_radius_source.l,d1
        move.w    d1,scene_search_radius.l
        rts

prepare_indexed_action_fields_com53_end:
        ifne    prepare_indexed_action_fields_com53_end-prepare_indexed_action_fields_com53-$5c
        fail    "prepare_indexed_action_fields_com53 size changed"
        endif
