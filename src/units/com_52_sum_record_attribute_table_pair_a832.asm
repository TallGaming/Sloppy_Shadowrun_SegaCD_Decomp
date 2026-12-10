; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_52.P [0xA832,0xA85A), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA958, +0xAB6E, +0xACCE, +0xACF6 belong to the matched com_52_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa832

record_attribute_table        equ     $00ffa6d0

com_52_sum_record_attribute_table_pair_a832:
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

com_52_sum_record_attribute_table_pair_a832_end:
        ifne    com_52_sum_record_attribute_table_pair_a832_end-$00ffa85a
        fail    "com_52_sum_record_attribute_table_pair_a832 size changed"
        endif
