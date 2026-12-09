; Prepare selected-record display fields for COM60 overlays.
; COM_60.P [0xADF2,0xAF30); 318 bytes in 2 overlays.
; D0 selects a four-byte descriptor. The selected record at $21ABD4
; chooses the descriptor table and supplies a mode for the matching index.
; The routine writes display fields and a row/column in the $21AB00 area.
; A helper and both data tables remain separate. Descriptor and record
; bounds and the division operand are not established.

        org     $00ffadf2

selected_value_index           equ     $00ffcfe4
descriptor_table_pointer       equ     $00ffcfea
selected_record_pointer        equ     $0021abd4
display_record_pointer         equ     $0021ab82
display_work_area              equ     $0021ab00
display_field_a                equ     $0021ab10
display_field_b                equ     $0021ab11
display_field_c                equ     $0021ab12
selected_mode                  equ     $0021ab06
previous_mode                  equ     $00ffcf85
default_mode                   equ     $00ffcf86
display_divisor                equ     $0021ab07
display_numerator              equ     $0021ab05
display_quotient               equ     $0021ab0d
display_column                 equ     $0021ab02
display_row                    equ     $0021ab03
fallback_descriptor_table      equ     $00ffa51a
mode_table                     equ     $00ffaf30
copy_descriptor_fields         equ     $00ffafb6

prepare_selected_record_panel_com60:
        ; Select the descriptor table and copy its fields.
        andi.w    #$ff,d0
        move.w    d0,selected_value_index.l
        lsl.w     #$2,d0
        movea.l   descriptor_table_pointer.l,a2
        movea.l   selected_record_pointer.l,a1
        cmpi.b    #$4,$44(a1)
        bcs.b     prepare_selected_record_panel_com60_descriptor_selected
        lea.l     fallback_descriptor_table.l,a2
prepare_selected_record_panel_com60_descriptor_selected:
        adda.w    d0,a2
        move.b    (a2)+,d0
        andi.b    #$7f,d0
        move.w    #$22,d1
        movea.l   display_record_pointer.l,a3
        lea.l     display_work_area.l,a4
        bsr.w     copy_descriptor_fields
        move.b    (a2)+,display_field_a.l
        move.b    (a2)+,display_field_b.l
        move.b    (a2)+,display_field_c.l
        clr.w     d0
        move.b    selected_mode.l,d0
        move.b    d0,previous_mode.l
        lea.l     mode_table.l,a5
        move.b    (a5,d0.w),default_mode.l
        move.w    selected_value_index.l,d0
        cmp.b     $5a(a1),d0
        bne.b     prepare_selected_record_panel_com60_use_default_mode
        move.b    $77(a1),selected_mode.l
        bra.b     prepare_selected_record_panel_com60_select_mode_values
prepare_selected_record_panel_com60_use_default_mode:
        move.b    default_mode.l,selected_mode.l
prepare_selected_record_panel_com60_select_mode_values:
        ; Derive mode-dependent display values.
        move.b    #$1,d0
        move.b    #$1,d1
        cmpi.b    #$0,selected_mode.l
        beq.b     prepare_selected_record_panel_com60_publish_quotient
        move.b    #$2,d0
        cmpi.b    #$1,selected_mode.l
        beq.b     prepare_selected_record_panel_com60_publish_quotient
        move.b    #$3,d1
        cmpi.b    #$2,selected_mode.l
        beq.b     prepare_selected_record_panel_com60_publish_quotient
        clr.w     d1
        move.b    display_divisor.l,d1
        clr.l     d0
        move.b    display_numerator.l,d0
        divu.w    d1,d0
prepare_selected_record_panel_com60_publish_quotient:
        move.b    d0,display_quotient.l
        move.b    d1,display_divisor.l
        cmpi.b    #$2,selected_mode.l
        beq.b     prepare_selected_record_panel_com60_advance_mode_two
        cmpi.b    #$3,selected_mode.l
        beq.b     prepare_selected_record_panel_com60_advance_mode_three
        rts
prepare_selected_record_panel_com60_advance_mode_two:
        ; Advance the row and column for the selected mode.
        addq.b    #$3,display_column.l
        addq.b    #$1,display_row.l
        bra.b     prepare_selected_record_panel_com60_clamp_row
prepare_selected_record_panel_com60_advance_mode_three:
        move.b    display_column.l,d0
        add.b     display_divisor.l,d0
        move.b    d0,display_column.l
        clr.l     d0
        move.b    display_divisor.l,d0
        divu.w    #$3,d0
        add.b     display_row.l,d0
        move.b    d0,display_row.l
prepare_selected_record_panel_com60_clamp_row:
        ; Clamp the resulting row.
        cmpi.b    #$4,display_row.l
        bcs.b     prepare_selected_record_panel_com60_return
        move.b    #$3,display_row.l
prepare_selected_record_panel_com60_return:
        rts

prepare_selected_record_panel_com60_end:
        ifne    prepare_selected_record_panel_com60_end-prepare_selected_record_panel_com60-$13e
        fail    "prepare_selected_record_panel_com60 size changed"
        endif
