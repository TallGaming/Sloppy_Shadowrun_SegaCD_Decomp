; Shadowrun Sega CD -- COM_68.P record-choice values at +0xAE4E
;
; Canonical [0xAE4E,0xAF8C), 318 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7A6A, +0xA806 enter this routine. It uses the
; selected-record and choice state used by matched record-choice panels.
; It derives and publishes choice values through the existing helper and
; overlay tables. Record and table bounds and runtime remain unproven.

        org     $00ffae4e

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
record_resource_table_pointer  equ     $0021ab82
selected_record                equ     $0021abd4
overlay_choice_table_a56a      equ     $00ffa56a
overlay_choice_table_af8c      equ     $00ffaf8c
existing_choice_helper         equ     $00ffb010
choice_state_cf87              equ     $00ffcf87
choice_state_cf88              equ     $00ffcf88
choice_state_cfe6              equ     $00ffcfe6
choice_state_cfec              equ     $00ffcfec

com_68_record_choice_values_ae4e:
        ; Read the selected record and choice state.
        andi.w    #$ff,d0
        move.w    d0,choice_state_cfe6.l
        lsl.w     #$2,d0
        movea.l   choice_state_cfec.l,a2
        movea.l   selected_record.l,a1
        cmpi.b    #$4,$40(a1)
        bcs.b     com_68_record_choice_values_ae4e_select_record_entry
        lea.l     overlay_choice_table_a56a.l,a2
com_68_record_choice_values_ae4e_select_record_entry:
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
        move.b    d0,choice_state_cf87.l
        lea.l     overlay_choice_table_af8c.l,a5
        move.b    (a5,d0.w),choice_state_cf88.l
        move.w    choice_state_cfe6.l,d0
        cmp.b     $5a(a1),d0
        bne.b     com_68_record_choice_values_ae4e_use_record_attribute
        move.b    $77(a1),selected_choice.l
        bra.b     com_68_record_choice_values_ae4e_prepare_choice_values
com_68_record_choice_values_ae4e_use_record_attribute:
        move.b    choice_state_cf88.l,selected_choice.l
com_68_record_choice_values_ae4e_prepare_choice_values:
        ; Prepare the choice values.
        move.b    #$1,d0
        move.b    #$1,d1
        cmpi.b    #$0,selected_choice.l
        beq.b     com_68_record_choice_values_ae4e_publish_choice_results
        move.b    #$2,d0
        cmpi.b    #$1,selected_choice.l
        beq.b     com_68_record_choice_values_ae4e_publish_choice_results
        move.b    #$3,d1
        cmpi.b    #$2,selected_choice.l
        beq.b     com_68_record_choice_values_ae4e_publish_choice_results
        clr.w     d1
        move.b    choice_result_b.l,d1
        clr.l     d0
        move.b    choice_state_05.l,d0
        divu.w    d1,d0
com_68_record_choice_values_ae4e_publish_choice_results:
        ; Publish the choice results.
        move.b    d0,choice_result_a.l
        move.b    d1,choice_result_b.l
        cmpi.b    #$2,selected_choice.l
        beq.b     com_68_record_choice_values_ae4e_adjust_choice_values
        cmpi.b    #$3,selected_choice.l
        beq.b     com_68_record_choice_values_ae4e_combine_choice_values
        rts
com_68_record_choice_values_ae4e_adjust_choice_values:
        addq.b    #$3,first_choice_value.l
        addq.b    #$1,second_choice_value.l
        bra.b     com_68_record_choice_values_ae4e_check_choice_limit
com_68_record_choice_values_ae4e_combine_choice_values:
        ; Combine the choice values.
        move.b    first_choice_value.l,d0
        add.b     choice_result_b.l,d0
        move.b    d0,first_choice_value.l
        clr.l     d0
        move.b    choice_result_b.l,d0
        divu.w    #$3,d0
        add.b     second_choice_value.l,d0
        move.b    d0,second_choice_value.l
com_68_record_choice_values_ae4e_check_choice_limit:
        ; Check the choice limit.
        cmpi.b    #$4,second_choice_value.l
        bcs.b     com_68_record_choice_values_ae4e_return_choice_values
        move.b    #$3,second_choice_value.l
com_68_record_choice_values_ae4e_return_choice_values:
        rts

com_68_record_choice_values_ae4e_end:
        ifne    com_68_record_choice_values_ae4e_end-$00ffaf8c
        fail    "COM_68.P record-choice values size changed"
        endif
