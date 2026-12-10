; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_66.P [0xA85E,0xA886), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA984, +0xAB9A, +0xACFA, +0xAD22 belong to the matched com_66_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa85e

record_attribute_table        equ     $00ffa6fc

com_66_sum_record_attribute_table_pair_a85e:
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

com_66_sum_record_attribute_table_pair_a85e_end:
        ifne    com_66_sum_record_attribute_table_pair_a85e_end-$00ffa886
        fail    "com_66_sum_record_attribute_table_pair_a85e size changed"
        endif
