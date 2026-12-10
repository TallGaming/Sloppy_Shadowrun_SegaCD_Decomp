; Shadowrun Sega CD -- COM_65.P selected-record fields at +0x70EE
;
; Canonical [0x70EE,0x71EC), 254 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x68DA enter this routine. Its layout
; and selected-record state match the maintained COM_30 field path. It
; draws record fields, values and labels through existing helpers.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ff70ee

selected_record                equ     $0021abd4
first_label_table              equ     $00ff72f8
second_label_table             equ     $00ff730e
record_field_table             equ     $00ff7756
draw_record_field              equ     $00ff7200
get_first_overlay_value        equ     $00ffa81e
draw_record_value              equ     $00ff7204
get_second_overlay_value       equ     $00ffa826
get_third_overlay_value        equ     $00ffa822
get_fourth_overlay_value       equ     $00ffa75a
draw_optional_record_field     equ     $00ff7260
draw_record_label              equ     $00ff729c

com_65_selected_record_fields_70ee:
        ; Prepare the selected-record fields for display.
        movea.l   selected_record.l,a2
        adda.l    #$48,a2
        move.w    #$e118,d5
        lea.l     record_field_table.l,a3
        move.w    #$5,d4
com_65_selected_record_fields_70ee_draw_primary_fields:
        ; Draw the primary field group.
        bsr.w     draw_record_field
        dbra      d4,com_65_selected_record_fields_70ee_draw_primary_fields
        movem.l   a2,-(a7)
        addq.l    #$1,a2
        lea.l     record_field_table.l,a3
        bsr.w     draw_record_field
        lea.l     record_field_table.l,a3
        bsr.w     draw_record_field
        movem.l   (a7)+,a2
        lea.l     record_field_table.l,a3
        bsr.w     draw_record_field
        movea.l   selected_record.l,a1
        move.w    #$e11e,d5
        lea.l     record_field_table.l,a3
        bsr.w     get_first_overlay_value
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     get_second_overlay_value
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     get_third_overlay_value
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     get_fourth_overlay_value
        lsl.w     #$1,d1
        move.w    d1,d0
        move.w    #$e81e,d5
        bsr.w     draw_record_value
        movea.l   selected_record.l,a2
        adda.l    #$52,a2
        move.w    #$e146,d5
        lea.l     record_field_table.l,a3
        move.w    #$7,d4
com_65_selected_record_fields_70ee_draw_secondary_fields:
        ; Draw the secondary field group.
        bsr.w     draw_record_field
        dbra      d4,com_65_selected_record_fields_70ee_draw_secondary_fields
        movea.l   selected_record.l,a2
        move.w    #$eb2e,d5
        clr.w     d4
        move.b    $78(a2),d4
        subq.w    #$1,d4
        bmi.b     com_65_selected_record_fields_70ee_first_optional_done
        bsr.w     draw_optional_record_field
com_65_selected_record_fields_70ee_first_optional_done:
        move.w    #$ecae,d5
        clr.w     d4
        move.b    $79(a2),d4
        subq.w    #$1,d4
        bmi.b     com_65_selected_record_fields_70ee_second_optional_done
        bsr.w     draw_optional_record_field
com_65_selected_record_fields_70ee_second_optional_done:
        clr.w     d0
        move.b    $78(a2),d0
        move.w    #$eb42,d5
        lea.l     first_label_table.l,a3
        ; Draw the remaining record labels.
        bsr.w     draw_record_label
        clr.w     d0
        move.b    $79(a2),d0
        move.w    #$ecc2,d5
        lea.l     second_label_table.l,a3
        bsr.w     draw_record_label
        rts

com_65_selected_record_fields_70ee_end:
        ifne    com_65_selected_record_fields_70ee_end-$00ff71ec
        fail    "com_65_selected_record_fields_70ee size changed"
        endif
