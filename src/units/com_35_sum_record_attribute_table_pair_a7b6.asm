; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_35.P [0xA7B6,0xA7DE), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA8DC, +0xAAF2, +0xAC52, +0xAC7A belong to the matched com_35_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7b6

record_attribute_table        equ     $00ffa654

com_35_sum_record_attribute_table_pair_a7b6:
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

com_35_sum_record_attribute_table_pair_a7b6_end:
        ifne    com_35_sum_record_attribute_table_pair_a7b6_end-$00ffa7de
        fail    "com_35_sum_record_attribute_table_pair_a7b6 size changed"
        endif
