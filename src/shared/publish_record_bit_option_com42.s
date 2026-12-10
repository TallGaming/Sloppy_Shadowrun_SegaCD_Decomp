; Publish the selected record bit-option value for COM_42.
; COM_42.P [0x68BA,0x68E0); 38 bytes in 6 game images.
; Store the selected option byte at record offset +$7D. Publish that
; value plus one in the shared result word. The matched bit-option list
; supplies the buffer. Bounds remain unproven.

        org     $00ff68ba

selected_option                equ     $00ffc718
option_buffer                  equ     $00ffc426
selected_record                equ     $00ffc4b4
published_option               equ     $00ffc4cc

publish_record_bit_option_com42:
        ; Publish the selected record bit-option value.
        move.w    selected_option.l,d0
        lea.l     option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7d(a1)
        addq.w    #$1,d1
        move.w    d1,published_option.l
        rts

publish_record_bit_option_com42_end:
        ifne    publish_record_bit_option_com42_end-publish_record_bit_option_com42-$26
        fail    "publish_record_bit_option_com42 size changed"
        endif
