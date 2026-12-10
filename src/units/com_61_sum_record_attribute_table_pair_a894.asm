; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_61.P [0xA894,0xA8BC), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA9BA, +0xABD0, +0xAD30, +0xAD58 belong to the matched com_61_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa894

record_attribute_table        equ     $00ffa732

com_61_sum_record_attribute_table_pair_a894:
        ; Add the table bytes selected by record bytes +$79 and +$78.
        movem.l d0/a2,-(a7)
        lea.l   record_attribute_table.l,a2
        clr.w   d0
        move.b  $79(a1),d0
        move.b  (a2,d0.w),d1
        clr.w   d0
        move.b  $78(a1),d0
        add.b   (a2,d0.w),d1
        andi.w  #$ff,d1
        movem.l (a7)+,d0/a2
        rts

com_61_sum_record_attribute_table_pair_a894_end:
        ifne    com_61_sum_record_attribute_table_pair_a894_end-$00ffa8bc
        fail    "com_61_sum_record_attribute_table_pair_a894 size changed"
        endif
