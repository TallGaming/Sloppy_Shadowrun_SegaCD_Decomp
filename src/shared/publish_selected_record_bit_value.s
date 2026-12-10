; Publish the selected bit-option value to the current record.
; COM_10.P [0x53EC,0x540E); 34 bytes in 32 game images.
; Read the option indexed by task word +$40. Store the byte in the
; selected record at +$7D and publish its zero-extended word.
; The selected-record bit-option list supplies the input. Bounds are unproven.

        org     $00ff53ec

bit_option_buffer              equ     $00ffcde2
selected_record                equ     $0021abd4
selected_bit_value             equ     $0021abec

publish_selected_record_bit_value:
        ; Read and publish the selected record option.
        move.w    $40(a0),d0
        lea.l     bit_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7d(a1)
        move.w    d1,selected_bit_value.l
        rts

publish_selected_record_bit_value_end:
        ifne    publish_selected_record_bit_value_end-publish_selected_record_bit_value-$22
        fail    "publish_selected_record_bit_value size changed"
        endif
