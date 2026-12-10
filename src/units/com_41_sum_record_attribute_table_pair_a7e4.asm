; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_41.P [0xA7E4,0xA80C), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA90A, +0xAB20, +0xAC80, +0xACA8 belong to the matched com_41_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7e4

record_attribute_table        equ     $00ffa682

com_41_sum_record_attribute_table_pair_a7e4:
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

com_41_sum_record_attribute_table_pair_a7e4_end:
        ifne    com_41_sum_record_attribute_table_pair_a7e4_end-$00ffa80c
        fail    "com_41_sum_record_attribute_table_pair_a7e4 size changed"
        endif
