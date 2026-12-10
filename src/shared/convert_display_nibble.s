; Convert one display-buffer nibble.
; COM_10.P [0x4DD6,0x4DE8); 18 bytes in 32 game images.
; Mask D0 to its low nibble, add four and cap the byte at $0E.
; The matched display-buffer converter calls this helper.

        org     $00ff4dd6

convert_display_nibble:
        ; Convert and cap the display nibble.
        andi.b    #$f,d0
        addq.b    #$4,d0
        cmpi.b    #$e,d0
        bcs.b     convert_display_nibble_done
        move.b    #$e,d0
convert_display_nibble_done:
        rts

convert_display_nibble_end:
        ifne    convert_display_nibble_end-convert_display_nibble-$12
        fail    "convert_display_nibble size changed"
        endif
