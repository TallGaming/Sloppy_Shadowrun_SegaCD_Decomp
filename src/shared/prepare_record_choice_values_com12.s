; Prepare the selected-record choice values for COM_12.
; COM_12.P [0xADC0,0xAEFE); 318 bytes in 2 game images.
; Read the selected record and the current choice tables. Update the
; choice fields used by the record-detail panel, then cap the final
; choice byte at three. Table and record bounds remain unproven.

        org     $00ffadc0

requested_choice_index         equ     $00ffcfe4
choice_data_pointer            equ     $00ffcfea
selected_record                equ     $0021abd4
fallback_choice_data           equ     $00ffa4e8
record_choice_pointer          equ     $0021ab82
choice_state                   equ     $0021ab00
choice_value_02                equ     $0021ab02
choice_value_03                equ     $0021ab03
choice_value_05                equ     $0021ab05
selected_choice                equ     $0021ab06
choice_value_07                equ     $0021ab07
choice_result                  equ     $0021ab0d
choice_value_10                equ     $0021ab10
choice_value_11                equ     $0021ab11
choice_value_12                equ     $0021ab12
previous_choice                equ     $00ffcf85
mapped_choice                  equ     $00ffcf86
choice_map_table               equ     $00ffaefe
read_record_choice_values      equ     $00ffaf84

prepare_record_choice_values_com12:
        ; Select the record and choice-data source.
        andi.w    #$ff,d0
        move.w    d0,requested_choice_index.l
        lsl.w     #$2,d0
        movea.l   choice_data_pointer.l,a2
        movea.l   selected_record.l,a1
        cmpi.b    #$4,$44(a1)
        bcs.b     prepare_record_choice_values_com12_choice_source_ready
        lea.l     fallback_choice_data.l,a2
prepare_record_choice_values_com12_choice_source_ready:
        ; Read the choice data and update the shared fields.
        adda.w    d0,a2
        move.b    (a2)+,d0
        andi.b    #$7f,d0
        move.w    #$22,d1
        movea.l   record_choice_pointer.l,a3
        lea.l     choice_state.l,a4
        bsr.w     read_record_choice_values
        move.b    (a2)+,choice_value_10.l
        move.b    (a2)+,choice_value_11.l
        move.b    (a2)+,choice_value_12.l
        clr.w     d0
        move.b    selected_choice.l,d0
        move.b    d0,previous_choice.l
        lea.l     choice_map_table.l,a5
        move.b    (a5,d0.w),mapped_choice.l
        move.w    requested_choice_index.l,d0
        cmp.b     $5a(a1),d0
        bne.b     prepare_record_choice_values_com12_use_mapped_choice
        move.b    $77(a1),selected_choice.l
        bra.b     prepare_record_choice_values_com12_choice_ready
prepare_record_choice_values_com12_use_mapped_choice:
        move.b    mapped_choice.l,selected_choice.l
prepare_record_choice_values_com12_choice_ready:
        ; Calculate the selected choice values.
        move.b    #$1,d0
        move.b    #$1,d1
        cmpi.b    #$0,selected_choice.l
        beq.b     prepare_record_choice_values_com12_publish_choice_values
        move.b    #$2,d0
        cmpi.b    #$1,selected_choice.l
        beq.b     prepare_record_choice_values_com12_publish_choice_values
        move.b    #$3,d1
        cmpi.b    #$2,selected_choice.l
        beq.b     prepare_record_choice_values_com12_publish_choice_values
        clr.w     d1
        move.b    choice_value_07.l,d1
        clr.l     d0
        move.b    choice_value_05.l,d0
        divu.w    d1,d0
prepare_record_choice_values_com12_publish_choice_values:
        move.b    d0,choice_result.l
        move.b    d1,choice_value_07.l
        cmpi.b    #$2,selected_choice.l
        beq.b     prepare_record_choice_values_com12_adjust_choice_values
        cmpi.b    #$3,selected_choice.l
        beq.b     prepare_record_choice_values_com12_combine_choice_values
        rts
prepare_record_choice_values_com12_adjust_choice_values:
        addq.b    #$3,choice_value_02.l
        addq.b    #$1,choice_value_03.l
        bra.b     prepare_record_choice_values_com12_cap_choice_value
prepare_record_choice_values_com12_combine_choice_values:
        move.b    choice_value_02.l,d0
        add.b     choice_value_07.l,d0
        move.b    d0,choice_value_02.l
        clr.l     d0
        move.b    choice_value_07.l,d0
        divu.w    #$3,d0
        add.b     choice_value_03.l,d0
        move.b    d0,choice_value_03.l
prepare_record_choice_values_com12_cap_choice_value:
        ; Cap the final choice value.
        cmpi.b    #$4,choice_value_03.l
        bcs.b     prepare_record_choice_values_com12_done
        move.b    #$3,choice_value_03.l
prepare_record_choice_values_com12_done:
        rts

prepare_record_choice_values_com12_end:
        ifne    prepare_record_choice_values_com12_end-prepare_record_choice_values_com12-$13e
        fail    "prepare_record_choice_values_com12 size changed"
        endif
