; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_14.P [0xAAB8,0xAAE0), 40 bytes; mapped direct caller(s)
; +0x4434, +0xABDE, +0xADF4, +0xAF54, +0xAF7C belong to the matched com_14_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffaab8

record_attribute_table        equ     $00ffa956

com_14_sum_record_attribute_table_pair_aab8:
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

com_14_sum_record_attribute_table_pair_aab8_end:
        ifne    com_14_sum_record_attribute_table_pair_aab8_end-$00ffaae0
        fail    "com_14_sum_record_attribute_table_pair_aab8 size changed"
        endif
