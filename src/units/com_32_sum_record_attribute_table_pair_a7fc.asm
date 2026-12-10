; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_32.P [0xA7FC,0xA824), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA922, +0xAB38, +0xAC98, +0xACC0 belong to the matched com_32_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7fc

record_attribute_table        equ     $00ffa69a

com_32_sum_record_attribute_table_pair_a7fc:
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

com_32_sum_record_attribute_table_pair_a7fc_end:
        ifne    com_32_sum_record_attribute_table_pair_a7fc_end-$00ffa824
        fail    "com_32_sum_record_attribute_table_pair_a7fc size changed"
        endif
