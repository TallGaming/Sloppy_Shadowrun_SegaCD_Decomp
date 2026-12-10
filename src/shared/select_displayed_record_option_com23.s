; Select the displayed record-option index.
; COM_23.P [0x856C,0x85A8); 60 bytes in 2 game images.
; Use the record-choice state to find the selected value in the matched
; option buffer. Publish its index or the original fallback index in
; the task record. Table and buffer bounds remain unproven.

        org     $00ff856c

choice_index                   equ     $00ffc2b8
choice_value_table             equ     $00ffc2be
record_option_buffer           equ     $00ffc32e

select_displayed_record_option_com23:
        ; Find the displayed record option.
        move.w    choice_index.l,d1
        lea.l     choice_value_table.l,a2
        clr.w     d0
        move.b    (a2,d1.w),d0
        lea.l     record_option_buffer.l,a2
        clr.w     d1
select_displayed_record_option_com23_next_option:
        ; Compare the next option.
        move.b    (a2)+,d2
        cmpi.b    #$ff,d2
        beq.b     select_displayed_record_option_com23_fallback_option
        cmp.b     d2,d0
        beq.b     select_displayed_record_option_com23_publish_option
        addq.w    #$1,d1
        bra.b     select_displayed_record_option_com23_next_option
select_displayed_record_option_com23_publish_option:
        move.w    d1,$40(a0)
        rts
select_displayed_record_option_com23_fallback_option:
        move.w    $42(a0),d1
        subq.w    #$1,d1
        move.w    d1,$40(a0)
        rts

select_displayed_record_option_com23_end:
        ifne    select_displayed_record_option_com23_end-select_displayed_record_option_com23-$3c
        fail    "select_displayed_record_option_com23 size changed"
        endif
