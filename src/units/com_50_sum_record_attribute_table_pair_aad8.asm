; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_50.P [0xAAD8,0xAB00), 40 bytes; mapped direct caller(s)
; +0x4484, +0xABFE, +0xAE14, +0xAF74, +0xAF9C belong to the matched com_50_record_pool_values_4444 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffaad8

record_attribute_table        equ     $00ffa976

com_50_sum_record_attribute_table_pair_aad8:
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

com_50_sum_record_attribute_table_pair_aad8_end:
        ifne    com_50_sum_record_attribute_table_pair_aad8_end-$00ffab00
        fail    "com_50_sum_record_attribute_table_pair_aad8 size changed"
        endif
