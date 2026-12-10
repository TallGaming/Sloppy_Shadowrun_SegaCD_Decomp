; Publish the selected option to the current record.
; COM_10.P [0x543E,0x5464); 38 bytes in 32 game images.
; Index the option bytes with task word +$40. Store the byte at record
; offset +$7E and its zero-extended value in the shared result word.
; The matched record-option path uses this data. Bounds are unproven.

        org     $00ff543e

option_buffer                  equ     $00ffcdea
selected_record                equ     $0021abd4
selected_value                 equ     $0021aae4

publish_selected_record_value:
        ; Read and publish the selected option value.
        move.w    $40(a0),d0
        lea.l     option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7e(a1)
        andi.w    #$ff,d1
        move.w    d1,selected_value.l
        rts

publish_selected_record_value_end:
        ifne    publish_selected_record_value_end-publish_selected_record_value-$26
        fail    "publish_selected_record_value size changed"
        endif
