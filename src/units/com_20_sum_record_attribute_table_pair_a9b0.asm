; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_20.P [0xA9B0,0xA9D8), 40 bytes; mapped direct caller(s)
; +0x4434, +0xAAD6, +0xACEC, +0xAE4C, +0xAE74 belong to the matched com_20_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa9b0

record_attribute_table        equ     $00ffa84e

com_20_sum_record_attribute_table_pair_a9b0:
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

com_20_sum_record_attribute_table_pair_a9b0_end:
        ifne    com_20_sum_record_attribute_table_pair_a9b0_end-$00ffa9d8
        fail    "com_20_sum_record_attribute_table_pair_a9b0 size changed"
        endif
