; Set display position from the selected record.
; COM_10.P [0xA06C,0xA088); 28 bytes in 31 overlays.
; Copy selected record word +$0A to A1+$0A; subtract $28 from its
; word +$0E and store the result at A1+$0E. D0 and A2 change.
; Record and position bounds are not established.

        org     $00ffa06c

selected_record         equ     $0021abda

position_display_from_selected_record:
        movea.l selected_record.l,a2
        move.w  $0a(a2),d0
        move.w  d0,$0a(a1)
        move.w  $0e(a2),d0
        subi.w  #$0028,d0
        move.w  d0,$0e(a1)
        rts

position_display_from_selected_record_end:
        ifne    position_display_from_selected_record_end-position_display_from_selected_record-$1c
        fail    "selected record display position size changed"
        endif
