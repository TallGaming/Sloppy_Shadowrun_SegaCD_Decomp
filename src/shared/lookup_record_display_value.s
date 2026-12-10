; Look up a selected-record display value.
; COM_10.P [0x7A60,0x7A74); 20 bytes in 33 game images.
; Index the existing three-column byte table with D1 and the low byte
; of D0 minus one. The record selection list uses this helper.
; Index and table bounds are unproven.

        org     $00ff7a60

record_display_value_table     equ     $00ff7a74

lookup_record_display_value:
        ; Compute the three-column table offset.
        andi.w    #$ff,d0
        subq.w    #$1,d0
        move.w    d1,d2
        lsl.w     #$1,d1
        add.w     d2,d1
        add.w     d0,d1
        move.b    record_display_value_table(pc,d1.w),d0
        rts

lookup_record_display_value_end:
        ifne    lookup_record_display_value_end-lookup_record_display_value-$14
        fail    "lookup_record_display_value size changed"
        endif
