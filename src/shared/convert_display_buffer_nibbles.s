; Convert 16 pairs from the display slot buffer to the adjacent buffer.
; COM_10.P [0x4DA0,0x4DD6); 54 bytes in 32 copies.
; The helper at entry+$36 converts one low nibble. For each pair, the
; first byte uses one conversion; the second combines two converted nibbles.
; D0-D2, D6, A2, A3 and condition codes change. Buffer bounds are unproven.

        org     $00ff4da0

display_slot_buffer     equ     $00ffc8b0
converted_display       equ     $00ffc910

convert_display_buffer_nibbles:
        lea     display_slot_buffer.l,a2
        lea     converted_display.l,a3
        move.w  #15,d6
.next_pair:
        move.b  (a2)+,d0
        bsr.w   convert_display_buffer_nibbles+$36
        move.b  d0,(a3)+
        move.b  (a2)+,d0
        move.b  d0,d1
        lsr.b   #4,d0
        bsr.w   convert_display_buffer_nibbles+$36
        move.b  d0,d2
        move.b  d1,d0
        bsr.w   convert_display_buffer_nibbles+$36
        lsl.b   #4,d2
        or.b    d2,d0
        move.b  d0,(a3)+
        dbra    d6,.next_pair
        rts

convert_display_buffer_nibbles_end:
        ifne    convert_display_buffer_nibbles_end-convert_display_buffer_nibbles-$36
        fail    "display nibble conversion size changed"
        endif
