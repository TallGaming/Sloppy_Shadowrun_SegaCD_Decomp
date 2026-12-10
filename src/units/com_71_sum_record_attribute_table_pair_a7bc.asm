; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_71.P [0xA7BC,0xA7E4), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA8E2, +0xAAF8, +0xAC58, +0xAC80 belong to the matched com_71_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7bc

record_attribute_table        equ     $00ffa65a

com_71_sum_record_attribute_table_pair_a7bc:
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

com_71_sum_record_attribute_table_pair_a7bc_end:
        ifne    com_71_sum_record_attribute_table_pair_a7bc_end-$00ffa7e4
        fail    "com_71_sum_record_attribute_table_pair_a7bc size changed"
        endif
