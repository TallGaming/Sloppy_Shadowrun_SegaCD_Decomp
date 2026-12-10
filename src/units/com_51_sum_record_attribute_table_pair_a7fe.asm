; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_51.P [0xA7FE,0xA826), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA924, +0xAB3A, +0xAC9A, +0xACC2 belong to the matched com_51_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa7fe

record_attribute_table        equ     $00ffa69c

com_51_sum_record_attribute_table_pair_a7fe:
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

com_51_sum_record_attribute_table_pair_a7fe_end:
        ifne    com_51_sum_record_attribute_table_pair_a7fe_end-$00ffa826
        fail    "com_51_sum_record_attribute_table_pair_a7fe size changed"
        endif
