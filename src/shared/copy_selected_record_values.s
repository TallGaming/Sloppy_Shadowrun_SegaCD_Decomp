; Copy incremented selected-record values to the result list.
; COM_10.P [0x4E1C,0x4E40); 36 bytes in 32 overlays.
; The low five bits of D1.w give the byte count. Each byte from $FFCE3A
; is incremented into $21A800; a $FF terminator follows the last byte.
; D0, D1, A2, A3 and condition codes change. List bounds are unproven.

        org     $00ff4e1c

result_list             equ     $0021a800
record_value_list       equ     $00ffce3a

copy_selected_record_values:
        lea     result_list.l,a2
        lea     record_value_list.l,a3
        andi.w  #$001f,d1
        beq.b   .terminate
        subq.w  #1,d1
.copy_value:
        move.b  (a3)+,d0
        addq.b  #1,d0
        move.b  d0,(a2)+
        dbra    d1,.copy_value
.terminate:
        move.b  #$ff,(a2)
        rts

copy_selected_record_values_end:
        ifne    copy_selected_record_values_end-copy_selected_record_values-$24
        fail    "selected record value copy size changed"
        endif
