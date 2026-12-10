; Publish the selected record-option value for COM_42.
; COM_42.P [0x691C,0x6944); 40 bytes in 6 game images.
; Index the record-option buffer, store the byte at selected-record
; offset +$7E, and publish the zero-extended word. The matched option
; list supplies the buffer. Bounds remain unproven.

        org     $00ff691c

selected_option                equ     $00ffc71a
option_buffer                  equ     $00ffc42e
selected_record                equ     $00ffc4b4
published_option               equ     $00ffc722

publish_record_option_value_com42:
        ; Publish the selected record option.
        move.w    selected_option.l,d0
        lea.l     option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7e(a1)
        andi.w    #$ff,d1
        move.w    d1,published_option.l
        rts

publish_record_option_value_com42_end:
        ifne    publish_record_option_value_com42_end-publish_record_option_value_com42-$28
        fail    "publish_record_option_value_com42 size changed"
        endif
