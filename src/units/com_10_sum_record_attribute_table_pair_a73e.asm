; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_10.P [0xA73E,0xA766), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA864, +0xAA7A, +0xABDA, +0xAC02 belong to the matched com_10_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa73e

record_attribute_table        equ     $00ffa5dc

com_10_sum_record_attribute_table_pair_a73e:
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

com_10_sum_record_attribute_table_pair_a73e_end:
        ifne    com_10_sum_record_attribute_table_pair_a73e_end-$00ffa766
        fail    "com_10_sum_record_attribute_table_pair_a73e size changed"
        endif
