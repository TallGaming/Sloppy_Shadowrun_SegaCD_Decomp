; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_22.P [0xA976,0xA99E), 40 bytes; mapped direct caller(s)
; +0x4434, +0xAA9C, +0xACB2, +0xAE12, +0xAE3A belong to the matched com_22_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa976

record_attribute_table        equ     $00ffa814

com_22_sum_record_attribute_table_pair_a976:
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

com_22_sum_record_attribute_table_pair_a976_end:
        ifne    com_22_sum_record_attribute_table_pair_a976_end-$00ffa99e
        fail    "com_22_sum_record_attribute_table_pair_a976 size changed"
        endif
