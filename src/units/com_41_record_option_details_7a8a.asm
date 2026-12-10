; Shadowrun Sega CD -- COM_41.P record-option details at +0x7A8A
;
; Canonical [0x7A8A,0x7B30), 166 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6D3A enter this routine. Its layout
; and selected-record state match the maintained COM_30 option path. It
; draws nonzero record-option details through existing helpers.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ff7a8a

selected_record                equ     $0021abd4
option_display_data            equ     $0021ab50
option_value_a                 equ     $0021ab56
option_value_b                 equ     $0021ab57
option_parameter_a             equ     $00ff7a86
option_parameter_b             equ     $00ff7a88
read_option_detail             equ     $00ffaffa
copy_record_choice_fields      equ     $00ff7b9a
draw_record_label_bytes        equ     $00ff7b52
draw_record_choice_value       equ     $00ff71ec
draw_record_option_symbol      equ     $00ff7b3a
draw_record_option_suffix      equ     $00ff7b42

com_41_record_option_details_7a8a:
        ; Set up the selected-record option scan.
        movea.l   selected_record.l,a1
        adda.w    #$67,a1
        move.w    #$c38c,d5
        move.w    #$5,d6
com_41_record_option_details_7a8a_next_option:
        ; Display the next nonzero option.
        clr.w     d0
        move.b    (a1)+,d0
        beq.w     com_41_record_option_details_7a8a_advance_option
        movem.l   d5/a1,-(a7)
        move.w    d0,option_parameter_a.l
        move.w    #$5,d0
        sub.w     d6,d0
        bsr.w     read_option_detail
        lea.l     option_display_data.l,a1
        bsr.w     copy_record_choice_fields
        move.w    #$9,d7
        bsr.w     draw_record_label_bytes
        addq.w    #$2,d5
        move.w    d5,option_parameter_b.l
        move.w    option_parameter_a.l,d0
        bsr.w     draw_record_choice_value
        addq.w    #$6,option_parameter_b.l
        move.w    option_parameter_b.l,d5
        bsr.w     draw_record_option_symbol
        addq.w    #$4,option_parameter_b.l
        move.w    option_parameter_b.l,d5
        addq.w    #$6,option_parameter_b.l
        move.w    option_parameter_a.l,d0
        lsr.w     #$1,d0
        add.b     option_value_a.l,d0
        bsr.w     draw_record_choice_value
        clr.w     d1
        move.b    option_value_b.l,d1
        move.w    option_parameter_b.l,d5
        bsr.w     draw_record_option_suffix
        movem.l   (a7)+,d5/a1
        addi.w    #$100,d5
com_41_record_option_details_7a8a_advance_option:
        ; Advance to the next option.
        dbra      d6,com_41_record_option_details_7a8a_next_option
        rts

com_41_record_option_details_7a8a_end:
        ifne    com_41_record_option_details_7a8a_end-$00ff7b30
        fail    "com_41_record_option_details_7a8a size changed"
        endif
