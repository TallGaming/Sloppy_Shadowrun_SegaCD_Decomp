; Shadowrun Sega CD -- COM_30.P record-choice values at +0xAF00
;
; Canonical [0xAF00,0xB03E), 318 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x782E, +0xA8B6 enter this routine. It uses the
; selected-record and choice state used by matched record-choice panels.
; It derives and publishes choice values through the existing helper and
; overlay tables. Record and table bounds and runtime remain unproven.

        org     $00ffaf00

record_choice_state            equ     $0021ab00
first_choice_value             equ     $0021ab02
second_choice_value            equ     $0021ab03
choice_state_05                equ     $0021ab05
selected_choice                equ     $0021ab06
choice_result_b                equ     $0021ab07
choice_result_a                equ     $0021ab0d
choice_value_10                equ     $0021ab10
choice_value_11                equ     $0021ab11
choice_value_12                equ     $0021ab12
record_resource_table_pointer          equ     $0021ab82
selected_record                equ     $0021abd4
overlay_choice_table_a628      equ     $00ffa628
overlay_choice_table_b03e      equ     $00ffb03e
existing_choice_helper         equ     $00ffb0c4
choice_work_value_a            equ     $00ffcf85
choice_work_value_b            equ     $00ffcf86
choice_index                   equ     $00ffcfe4
option_table_pointer           equ     $00ffcfea

com_30_record_choice_values_af00:
        ; Read the selected record and choice state.
        andi.w    #$ff,d0
        move.w    d0,choice_index.l
        lsl.w     #$2,d0
        movea.l   option_table_pointer.l,a2
        movea.l   selected_record.l,a1
        cmpi.b    #$4,$44(a1)
        bcs.b     com_30_record_choice_values_af00_select_record_entry
        lea.l     overlay_choice_table_a628.l,a2
com_30_record_choice_values_af00_select_record_entry:
        ; Read the selected record entry.
        adda.w    d0,a2
        move.b    (a2)+,d0
        andi.b    #$7f,d0
        move.w    #$22,d1
        movea.l   record_resource_table_pointer.l,a3
        lea.l     record_choice_state.l,a4
        bsr.w     existing_choice_helper
        move.b    (a2)+,choice_value_10.l
        move.b    (a2)+,choice_value_11.l
        move.b    (a2)+,choice_value_12.l
        clr.w     d0
        move.b    selected_choice.l,d0
        move.b    d0,choice_work_value_a.l
        lea.l     overlay_choice_table_b03e.l,a5
        move.b    (a5,d0.w),choice_work_value_b.l
        move.w    choice_index.l,d0
        cmp.b     $5a(a1),d0
        bne.b     com_30_record_choice_values_af00_use_record_attribute
        move.b    $77(a1),selected_choice.l
        bra.b     com_30_record_choice_values_af00_prepare_choice_values
com_30_record_choice_values_af00_use_record_attribute:
        move.b    choice_work_value_b.l,selected_choice.l
com_30_record_choice_values_af00_prepare_choice_values:
        ; Prepare the choice values.
        move.b    #$1,d0
        move.b    #$1,d1
        cmpi.b    #$0,selected_choice.l
        beq.b     com_30_record_choice_values_af00_publish_choice_results
        move.b    #$2,d0
        cmpi.b    #$1,selected_choice.l
        beq.b     com_30_record_choice_values_af00_publish_choice_results
        move.b    #$3,d1
        cmpi.b    #$2,selected_choice.l
        beq.b     com_30_record_choice_values_af00_publish_choice_results
        clr.w     d1
        move.b    choice_result_b.l,d1
        clr.l     d0
        move.b    choice_state_05.l,d0
        divu.w    d1,d0
com_30_record_choice_values_af00_publish_choice_results:
        ; Publish the choice results.
        move.b    d0,choice_result_a.l
        move.b    d1,choice_result_b.l
        cmpi.b    #$2,selected_choice.l
        beq.b     com_30_record_choice_values_af00_adjust_choice_values
        cmpi.b    #$3,selected_choice.l
        beq.b     com_30_record_choice_values_af00_combine_choice_values
        rts
com_30_record_choice_values_af00_adjust_choice_values:
        addq.b    #$3,first_choice_value.l
        addq.b    #$1,second_choice_value.l
        bra.b     com_30_record_choice_values_af00_check_choice_limit
com_30_record_choice_values_af00_combine_choice_values:
        ; Combine the choice values.
        move.b    first_choice_value.l,d0
        add.b     choice_result_b.l,d0
        move.b    d0,first_choice_value.l
        clr.l     d0
        move.b    choice_result_b.l,d0
        divu.w    #$3,d0
        add.b     second_choice_value.l,d0
        move.b    d0,second_choice_value.l
com_30_record_choice_values_af00_check_choice_limit:
        ; Check the choice limit.
        cmpi.b    #$4,second_choice_value.l
        bcs.b     com_30_record_choice_values_af00_return_choice_values
        move.b    #$3,second_choice_value.l
com_30_record_choice_values_af00_return_choice_values:
        rts

com_30_record_choice_values_af00_end:
        ifne    com_30_record_choice_values_af00_end-$00ffb03e
        fail    "COM_30.P record-choice values size changed"
        endif
