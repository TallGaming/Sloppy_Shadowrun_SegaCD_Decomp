; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_40.P [0xA7B8,0xA7E0), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA8DE, +0xAAF4, +0xAC54, +0xAC7C belong to the matched com_40_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7b8

record_attribute_table        equ     $00ffa656

com_40_sum_record_attribute_table_pair_a7b8:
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

com_40_sum_record_attribute_table_pair_a7b8_end:
        ifne    com_40_sum_record_attribute_table_pair_a7b8_end-$00ffa7e0
        fail    "com_40_sum_record_attribute_table_pair_a7b8 size changed"
        endif
