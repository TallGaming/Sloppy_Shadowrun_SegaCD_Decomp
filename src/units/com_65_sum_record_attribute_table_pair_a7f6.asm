; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_65.P [0xA7F6,0xA81E), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA91C, +0xAB32, +0xAC92, +0xACBA belong to the matched com_65_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7f6

record_attribute_table        equ     $00ffa694

com_65_sum_record_attribute_table_pair_a7f6:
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

com_65_sum_record_attribute_table_pair_a7f6_end:
        ifne    com_65_sum_record_attribute_table_pair_a7f6_end-$00ffa81e
        fail    "com_65_sum_record_attribute_table_pair_a7f6 size changed"
        endif
