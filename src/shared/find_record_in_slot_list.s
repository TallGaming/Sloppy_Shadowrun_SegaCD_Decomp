; Find the record ID in the five-byte record slot list.
; COM_10.P [0x8B10,0x8B2C); 28 bytes in 32 overlays.
; Compare record byte +$01 with the list at $FFBFF6. Return its zero-based
; slot in D5.w, or 5 if absent. D0.b, D6.w, A2 and condition codes change.
; Record and list bounds are not established.

        org     $00ff8b10

record_slot_list        equ     $00ffbff6

find_record_in_slot_list:
        lea     record_slot_list.l,a2
        move.b  $01(a0),d0
        clr.w   d5
        move.w  #4,d6
.next_slot:
        cmp.b   (a2)+,d0
        beq.b   .done
        addq.w  #1,d5
        dbra    d6,.next_slot
.done:
        rts

find_record_in_slot_list_end:
        ifne    find_record_in_slot_list_end-find_record_in_slot_list-$1c
        fail    "record slot lookup size changed"
        endif
