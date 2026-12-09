; Draw selected record details for COM_42 through COM_44.
; COM_42.P [0x7BF2,0x7CC6); 212 bytes in 3 overlays.
; The selected record pointer is at $FFC4B4. Two record byte groups,
; several helper-derived values and fields +$73/+$74 are passed to
; existing display helpers at fixed destinations. The matched action
; display routine uses the same selected record. Record bounds and helper
; effects are not established; data tables remain outside this source.

        org     $00ff7bf2

selected_action_record         equ     $00ffc4b4
field_label_table              equ     $00ff7f7c
first_marker_table             equ     $00ff7db6
second_marker_table            equ     $00ff7dcc
draw_record_field              equ     $00ff7cc6
draw_record_value              equ     $00ff7cca
draw_record_markers            equ     $00ff7d26
draw_marker_label              equ     $00ff7d62
query_record_value_a           equ     $00ff9a3c
query_record_value_b           equ     $00ff9a5e
query_record_value_c           equ     $00ff9a4a
query_record_value_d           equ     $00ff9a4e

draw_selected_record_details_com42:
        ; Draw the first group of record bytes and helper-derived values.
        movea.l   selected_action_record.l,a2
        adda.l    #$40,a2
        move.w    #$e118,d5
        lea.l     field_label_table.l,a3
        move.w    #$8,d4
draw_selected_record_details_com42_first_field_loop:
        bsr.w     draw_record_field
        dbra      d4,draw_selected_record_details_com42_first_field_loop
        movea.l   selected_action_record.l,a1
        move.w    #$e11e,d5
        lea.l     field_label_table.l,a3
        bsr.w     query_record_value_a
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     query_record_value_b
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     query_record_value_c
        move.w    d1,d0
        bsr.w     draw_record_value
        bsr.w     query_record_value_d
        move.w    d1,d0
        move.w    #$e91e,d5
        bsr.w     draw_record_value
        movea.l   selected_action_record.l,a2
        adda.l    #$4a,a2
        move.w    #$e146,d5
        lea.l     field_label_table.l,a3
        move.w    #$7,d4
draw_selected_record_details_com42_second_field_loop:
        ; Draw the second group of record bytes.
        bsr.w     draw_record_field
        dbra      d4,draw_selected_record_details_com42_second_field_loop
        movea.l   selected_action_record.l,a2
        move.w    #$eb2e,d5
        clr.w     d4
        move.b    $73(a2),d4
        subq.w    #$1,d4
        bmi.b     draw_selected_record_details_com42_second_marker_group
        bsr.w     draw_record_markers
draw_selected_record_details_com42_second_marker_group:
        ; Draw marker groups selected by the record counts.
        move.w    #$ecae,d5
        clr.w     d4
        move.b    $74(a2),d4
        subq.w    #$1,d4
        bmi.b     draw_selected_record_details_com42_draw_marker_labels
        bsr.w     draw_record_markers
draw_selected_record_details_com42_draw_marker_labels:
        ; Draw the labels for those marker groups.
        clr.w     d0
        move.b    $73(a2),d0
        move.w    #$eb42,d5
        lea.l     first_marker_table.l,a3
        bsr.w     draw_marker_label
        clr.w     d0
        move.b    $74(a2),d0
        move.w    #$ecc2,d5
        lea.l     second_marker_table.l,a3
        bsr.w     draw_marker_label
        rts

draw_selected_record_details_com42_end:
        ifne    draw_selected_record_details_com42_end-draw_selected_record_details_com42-$d4
        fail    "draw_selected_record_details_com42 size changed"
        endif
