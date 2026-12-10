; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_21.P [0xA7EA,0xA812), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA910, +0xAB26, +0xAC86, +0xACAE belong to the matched com_21_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7ea

record_attribute_table        equ     $00ffa688

com_21_sum_record_attribute_table_pair_a7ea:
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

com_21_sum_record_attribute_table_pair_a7ea_end:
        ifne    com_21_sum_record_attribute_table_pair_a7ea_end-$00ffa812
        fail    "com_21_sum_record_attribute_table_pair_a7ea size changed"
        endif
