; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_31.P [0xA83E,0xA866), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA964, +0xAB7A, +0xACDA, +0xAD02 belong to the matched com_31_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa83e

record_attribute_table        equ     $00ffa6dc

com_31_sum_record_attribute_table_pair_a83e:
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

com_31_sum_record_attribute_table_pair_a83e_end:
        ifne    com_31_sum_record_attribute_table_pair_a83e_end-$00ffa866
        fail    "com_31_sum_record_attribute_table_pair_a83e size changed"
        endif
