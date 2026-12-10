; Select the current record bit-option index.
; COM_23.P [0x6422,0x645E); 60 bytes in 2 game images.
; Find the selected record byte +$7D in the matched bit-option buffer
; and publish its index, or the original fallback index. Record and
; buffer bounds remain unproven.

        org     $00ff6422

selected_record                equ     $00ffc3b4
record_option_buffer           equ     $00ffc326
option_count                   equ     $00ffc60e
selected_option                equ     $00ffc618

select_record_bit_option_com23:
        ; Find the selected record bit option.
        movea.l   selected_record.l,a2
        clr.w     d0
        move.b    $7d(a2),d0
        lea.l     record_option_buffer.l,a2
        clr.w     d1
select_record_bit_option_com23_next_option:
        ; Compare the next option.
        move.b    (a2)+,d2
        cmpi.b    #$ff,d2
        beq.b     select_record_bit_option_com23_fallback_option
        cmp.b     d2,d0
        beq.b     select_record_bit_option_com23_publish_option
        addq.w    #$1,d1
        bra.b     select_record_bit_option_com23_next_option
select_record_bit_option_com23_publish_option:
        move.w    d1,selected_option.l
        rts
select_record_bit_option_com23_fallback_option:
        move.w    option_count.l,d1
        subq.w    #$1,d1
        move.w    d1,selected_option.l
        rts

select_record_bit_option_com23_end:
        ifne    select_record_bit_option_com23_end-select_record_bit_option_com23-$3c
        fail    "select_record_bit_option_com23 size changed"
        endif
